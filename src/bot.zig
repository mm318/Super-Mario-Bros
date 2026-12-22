//! The computer player. It presses the same five buttons a person does.
//!
//! It plans by trying button sequences on copies of the game: a beam search
//! keeps the most promising futures, a few ticks longer each round, and the
//! best one supplies the next buttons. Beyond that horizon, futures are ranked
//! by how soon each player could reach every coin, enemy, and mushroom
//! (`nav.zig`).
//!
//! The search runs while the previous buttons play out, starting from where
//! they will leave the game, so the bot answers a surprise about as late as a
//! quick person would. It plays fair: `perceive` strips everything a person
//! could not see, and the copies never spawn anything.
const std = @import("std");
const nav = @import("nav.zig");
const sim = @import("game.zig");

const Actor = sim.Actor;
const Game = sim.Game;
const Input = sim.Input;
const Player = sim.Player;

/// Point values, on a scale where a coin is worth 100.
pub const Tuning = struct {
    coin: f32 = 100,
    match_point: f32 = 2.2,
    kick: f32 = 65,
    flip: f32 = 22,
    crab_flip: f32 = 13,
    mushroom: f32 = 80,
    size_swap: f32 = 100,
    hurt: f32 = 130,
    rival_hurt: f32 = 90,
    stun: f32 = 16,
    stunned: f32 = 22,
    bump_rival: f32 = 14,
    danger: f32 = 26,
    wait: f32 = 9,
    /// How much a rival's prospects count against the bot's own.
    spite: f32 = 0.6,
    /// Lead in ticks that makes the closer player three times as likely to win a race.
    contest: f32 = 25,
    /// Ticks for a future reward to lose half its value.
    half_life: f32 = 80,
    round: f32 = 3000,
    /// Cost of changing direction or pressing jump, so the bot does not fidget.
    fidget: f32 = 0.6,
    /// Ticks after stunning the rival before doing it again earns anything.
    /// Bumps can come faster than a stun wears off; people deserve a turn.
    mercy: f32 = 120,
};

/// Ticks each set of buttons is held.
const hold = 6;
const max_reaction = 4;
/// A plan lists what to press for each hold. The search settles the near
/// future one hold at a time, then looks further ahead in longer steps.
const steps = [_]u8{ 1, 1, 1, 1, 1, 1, 2, 2, 2 };
const plan_len = 12;
const Plan = [plan_len]u8;
const beam_width = 16;

/// Item and enemy paths are sampled this often, this far ahead.
const path_step = 8;
const path_len = 41;

const actions = [_]Input{
    .{},
    .{ .left = true },
    .{ .left = true, .run = true },
    .{ .right = true },
    .{ .right = true, .run = true },
    .{ .jump = true },
    .{ .left = true, .jump = true },
    .{ .left = true, .run = true, .jump = true },
    .{ .right = true, .jump = true },
    .{ .right = true, .run = true, .jump = true },
    .{ .down = true },
};

const Node = struct {
    game: Game = .{},
    /// Points already banked along the way.
    banked: f32 = 0,
    /// Banked points plus prospects.
    score: f32 = -1e9,
    /// Indices into `actions`, of which the first `holds` have been tried.
    plan: Plan = @splat(0),
    holds: u8 = 0,

    fn ticks(n: Node) i32 {
        return @as(i32, n.holds) * hold;
    }
};

const Sample = struct { spot: nav.Spot, state: sim.State, active: bool };

const Beam = struct {
    nodes: [beam_width]Node = undefined,
    keys: [beam_width]u64 = undefined,
    len: usize = 0,

    /// Keeps the best nodes in descending order, one per distinct situation.
    fn insert(b: *Beam, node: *const Node) void {
        if (b.len == beam_width and node.score <= b.nodes[b.len - 1].score) return;
        const key = situation(&node.game);
        var end = b.len;
        for (b.keys[0..b.len], 0..) |k, i| if (k == key) {
            if (b.nodes[i].score >= node.score) return;
            end = i;
            break;
        };
        if (end == beam_width) end -= 1 else if (end == b.len) b.len += 1;

        var at = end;
        while (at > 0 and b.nodes[at - 1].score < node.score) : (at -= 1) {
            b.nodes[at] = b.nodes[at - 1];
            b.keys[at] = b.keys[at - 1];
        }
        b.nodes[at] = node.*;
        b.keys[at] = key;
    }
};

pub const Bot = struct {
    /// Which player the bot controls.
    self: usize = 1,
    tuning: Tuning = .{},
    map: nav.Map = .{},
    /// Decisions take effect this many holds after the bot last looked, so a
    /// surprise goes unanswered for `reaction` to `reaction + 1` holds.
    reaction: usize = 2,
    /// Indices into `actions`: the buttons now pressed, then those decided on.
    queue: [max_reaction]u8 = @splat(0),
    clock: u8 = 0,
    /// Ticks left before stunning the rival is worth anything again.
    mercy: i32 = 0,
    rival_stun: u8 = 0,
    /// `mercy` as counted from the start of the search.
    truce: i32 = 0,
    depth: usize = 0,
    paths: [24][path_len]Sample = undefined,
    beams: [2]Beam = .{ .{}, .{} },
    /// The last plan carried on, which the search never drops. Otherwise
    /// "wait a moment, then go" could look best time after time.
    steady: Node = .{},

    /// Call once per tick, before `Game.update`, for the buttons to press.
    pub fn update(bot: *Bot, g: *const Game) Input {
        if (g.phase != .playing) {
            if (g.phase != .paused) bot.reset();
            return .{};
        }
        const stun = g.players[1 - bot.self].floor_stun;
        bot.mercy = if (stun > bot.rival_stun)
            @intFromFloat(bot.tuning.mercy)
        else
            @max(0, bot.mercy - 1);
        bot.rival_stun = stun;

        if (bot.clock == 0) {
            if (bot.depth > 0) {
                std.mem.copyForwards(u8, bot.queue[0 .. max_reaction - 1], bot.queue[1..]);
                bot.decide();
            }
            bot.begin(g);
        } else {
            // Spread the search over the ticks before the next decision.
            const goal = steps.len * @as(usize, bot.clock) / (hold - 1);
            while (bot.depth < goal) bot.deepen();
        }
        bot.clock = (bot.clock + 1) % hold;
        return actions[bot.queue[0]];
    }

    fn reset(bot: *Bot) void {
        bot.map.init();
        bot.queue = @splat(0);
        bot.steady.plan = @splat(0);
        bot.clock = 0;
        bot.depth = 0;
        bot.mercy = 0;
        bot.rival_stun = 0;
    }

    /// Adopts the best plan: queues its first buttons and remembers the rest.
    fn decide(bot: *Bot) void {
        const best = &bot.beams[bot.depth % 2].nodes[0];
        const plan = if (best.score > bot.steady.score + bot.tuning.fidget)
            best.plan
        else
            bot.steady.plan;
        bot.queue[bot.reaction - 1] = plan[0];
        bot.steady.plan[0 .. plan_len - 1].* = plan[1..].*;
        bot.steady.plan[plan_len - 1] = plan[plan_len - 1];
    }

    /// Starts a search from where the buttons already decided on will leave the game.
    fn begin(bot: *Bot, g: *const Game) void {
        bot.map.init();
        var root: Node = .{ .game = perceive(g, bot.self) };
        for (bot.queue[0..bot.reaction]) |n| {
            for (0..hold) |_| bot.advance(&root.game, actions[n]);
        }
        root.game.sound_count = 0;
        bot.tracePaths(&root.game);
        bot.truce = bot.mercy - @as(i32, @intCast(bot.reaction * hold));
        bot.beams[0].len = 1;
        bot.beams[0].nodes[0] = root;
        const plan = bot.steady.plan;
        bot.steady = root;
        bot.steady.plan = plan;
        bot.depth = 0;
    }

    fn advance(bot: *const Bot, g: *Game, input: Input) void {
        var inputs: [2]Input = undefined;
        inputs[bot.self] = input;
        inputs[1 - bot.self] = guessInput(g, 1 - bot.self);
        g.update(inputs);
    }

    /// Where every item and enemy goes if nobody interferes.
    fn tracePaths(bot: *Bot, root: *const Game) void {
        var g = root.*;
        for (&g.players) |*p| p.dead = true;
        for (0..path_len) |k| {
            for (g.actors, 0..) |a, slot| bot.paths[slot][k] = .{
                .spot = spotOf(a),
                .state = a.state,
                .active = a.active and !a.inPipe(),
            };
            for (0..path_step) |_| g.update(.{ .{}, .{} });
            g.sound_count = 0;
        }
    }

    /// Extends every surviving plan by one step of each action.
    fn deepen(bot: *Bot) void {
        const from = &bot.beams[bot.depth % 2];
        const to = &bot.beams[(bot.depth + 1) % 2];
        const step = steps[bot.depth];
        to.len = 0;
        for (from.nodes[0..from.len]) |*parent| bot.branch(parent, step, to);
        if (bot.depth > 0) bot.branch(&bot.steady, step, to);

        const plan = bot.steady.plan;
        bot.steady = bot.extend(&bot.steady, plan[bot.steady.holds..][0..step]);
        to.insert(&bot.steady);
        bot.depth += 1;
    }

    fn branch(bot: *const Bot, parent: *const Node, step: u8, to: *Beam) void {
        if (parent.game.phase != .playing) return to.insert(parent);
        const me = parent.game.players[bot.self];
        for (actions, 0..) |action, n| {
            if (action.down and !(me.ground and me.big)) continue;
            const presses: [2]u8 = @splat(@intCast(n));
            to.insert(&bot.extend(parent, presses[0..step]));
        }
    }

    /// Plays on from `parent` with the given buttons and scores the outcome.
    fn extend(bot: *const Bot, parent: *const Node, presses: []const u8) Node {
        var child = parent.*;
        if (parent.game.phase != .playing) return child;
        for (presses) |n| {
            const last = if (child.holds > 0)
                child.plan[child.holds - 1]
            else
                bot.queue[bot.reaction - 1];
            child.banked -= bot.fidget(actions[last], actions[n]);
            child.plan[child.holds] = n;
            child.holds += 1;
            for (0..hold) |_| {
                if (child.game.phase == .playing) bot.advance(&child.game, actions[n]);
            }
        }
        child.game.sound_count = 0;

        const now = child.ticks();
        child.banked += bot.discount(now) * bot.gains(&parent.game, &child.game, now);
        child.score = child.banked;
        if (child.game.phase == .playing) {
            child.score += bot.discount(now) * bot.prospects(&child.game, now);
        }
        return child;
    }

    fn discount(bot: *const Bot, ticks: i32) f32 {
        return std.math.exp2(-@as(f32, @floatFromInt(ticks)) / bot.tuning.half_life);
    }

    fn fidget(bot: *const Bot, before: Input, after: Input) f32 {
        const turned = before.left != after.left or before.right != after.right;
        const jumped = after.jump and !before.jump;
        const cost = bot.tuning.fidget;
        return (if (turned) cost else 0) + (if (jumped) cost else 0);
    }

    fn coinValue(bot: *const Bot, p: Player) f32 {
        return bot.tuning.coin * (if (p.coins >= 4) bot.tuning.match_point else 1);
    }

    /// Points for what happened during one step.
    fn gains(bot: *const Bot, before: *const Game, after: *const Game, now: i32) f32 {
        const t = bot.tuning;
        const me0 = before.players[bot.self];
        const me1 = after.players[bot.self];
        const rival0 = before.players[1 - bot.self];
        const rival1 = after.players[1 - bot.self];
        if (after.phase != .playing) return if (after.winner == bot.self) t.round else -t.round;

        var sum: f32 = 0;
        if (me1.coins > me0.coins) sum += bot.coinValue(me0) * 1.05;
        if (rival1.coins > rival0.coins) sum -= bot.coinValue(rival0) * t.spite * 1.05;
        if (me0.big and !me1.big) sum -= t.hurt;
        if (!me0.big and me1.big) sum += t.mushroom;
        if (rival0.big and !rival1.big) sum += t.rival_hurt;
        if (!rival0.big and rival1.big) sum -= t.mushroom * t.spite;
        if (rival1.floor_stun > rival0.floor_stun and now > bot.truce) sum += t.stun;
        if (me1.floor_stun > me0.floor_stun) sum -= t.stunned;
        if (after.defeated > before.defeated) {
            if (me1.kick_timer > me0.kick_timer) sum += t.kick * 1.05;
            if (rival1.kick_timer > rival0.kick_timer) sum -= t.kick * t.spite;
        }
        return sum;
    }

    /// Points for what each player could reach from here, less any danger.
    fn prospects(bot: *const Bot, g: *const Game, now: i32) f32 {
        const t = bot.tuning;
        const me = g.players[bot.self];
        const rival = g.players[1 - bot.self];
        const a = nav.Start.of(me);
        const b = nav.Start.of(rival);
        var mine: Prospects = .{};
        var theirs: Prospects = .{};
        var danger: f32 = 0;

        for (g.actors, 0..) |actor, slot| {
            if (!actor.active or actor.state == .dead or actor.pickup_timer > 0) continue;
            danger += threat(me, actor);
            if (actor.inPipe() and !actor.collectible()) continue;

            var value: [2]f32 = .{ 0, 0 };
            var at: [2]i32 = undefined;
            switch (actor.kind) {
                19 => value = .{ bot.coinValue(me), bot.coinValue(rival) },
                16 => value = .{
                    if (me.big) 4 else t.mushroom,
                    if (rival.big) 4 else t.mushroom,
                },
                17 => value = .{
                    if (!me.big and rival.big) t.size_swap else 0,
                    if (me.big and !rival.big) t.size_swap else 0,
                },
                else => {},
            }
            if (actor.collectible()) {
                at = .{ bot.meet(slot, now, a, false), bot.meet(slot, now, b, false) };
            } else if (actor.kind >= 4) {
                continue;
            } else if (actor.state == .flipped) {
                value = @splat(t.kick);
                const spot = spotOf(actor);
                at = .{
                    @max(a.time(&bot.map, spot), me.invincible),
                    @max(b.time(&bot.map, spot), rival.invincible),
                };
                for (&value, at) |*v, ticks| if (ticks + 12 > actor.timer) {
                    v.* = 0;
                };
            } else {
                value = @splat(if (actor.kind == 2 and actor.hits == 0) t.crab_flip else t.flip);
                at = .{ bot.meet(slot, now, a, true), bot.meet(slot, now, b, true) };
            }

            // Whoever is closer will probably get there first, but nothing is
            // conceded: the rival may hesitate, slip, or want something else.
            const lead = @as(f32, @floatFromInt(at[1] - at[0])) / t.contest;
            const share = 0.5 + 0.5 * lead / (1 + @abs(lead));
            mine.add(value[0] * share * bot.discount(at[0]));
            theirs.add(value[1] * (1 - share) * bot.discount(at[1]));
        }

        if (rival.ground and now > bot.truce) {
            mine.add(t.bump_rival * bot.discount(a.bumpTime(&bot.map, b.landing.spot)));
        }

        // With nothing else to do, wait below the upper pipes.
        const left = a.time(&bot.map, .{ .surface = .middle, .x = 88 });
        const right = a.time(&bot.map, .{ .surface = .middle, .x = 168 });
        const wait = t.wait * bot.discount(@min(left, right));

        danger *= t.danger * (if (me.big) @as(f32, 1) else 1.8);
        return mine.total() - t.spite * theirs.total() + wait - danger;
    }

    /// Ticks until a player can touch the item in `slot`, or bump the platform
    /// it walks on, given where it will be by then.
    fn meet(bot: *const Bot, slot: usize, now: i32, from: nav.Start, bump: bool) i32 {
        var best: i32 = 400;
        var k: usize = @intCast(@divFloor(now, path_step));
        while (k < path_len) : (k += 1) {
            const wait = @as(i32, @intCast(k)) * path_step - now;
            if (wait >= best) break;
            const s = bot.paths[slot][k];
            if (!s.active or (bump and s.state != .walking)) continue;
            const ticks = if (bump)
                from.bumpTime(&bot.map, s.spot)
            else
                from.time(&bot.map, s.spot);
            if (ticks >= nav.unreachable_ticks) continue;
            best = @min(best, @max(wait, ticks));
        }
        return best;
    }
};

/// The best prospect counts in full, the others less and less.
const Prospects = struct {
    first: f32 = 0,
    second: f32 = 0,
    rest: f32 = 0,

    fn add(p: *Prospects, value: f32) void {
        if (value > p.first) {
            p.rest += p.second;
            p.second = p.first;
            p.first = value;
        } else if (value > p.second) {
            p.rest += p.second;
            p.second = value;
        } else p.rest += value;
    }

    fn total(p: Prospects) f32 {
        return p.first + 0.4 * p.second + 0.15 * p.rest;
    }
};

fn spotOf(a: Actor) nav.Spot {
    return nav.below(nav.centerX(a.x), @divFloor(a.y, 16));
}

/// How close a harmful enemy is to hitting a player, from 0 to 1.
fn threat(p: Player, a: Actor) f32 {
    if (a.collectible() or a.state == .flipped or a.state == .dead or a.inPipe()) return 0;
    if (p.invincible > 40) return 0;
    const dy: i32 = @intCast(@abs(@divFloor(a.y - p.y, 16)));
    if (dy > 30) return 0;
    const dx = nav.offset(nav.centerX(p.x), nav.centerX(a.x));
    const closing = if (dx > 0) p.vx - a.vx else a.vx - p.vx;
    const reach = 26 + @max(0, closing);
    const distance: i32 = @intCast(@abs(dx));
    if (distance >= reach) return 0;
    const near = 1 - @as(f32, @floatFromInt(distance)) / @as(f32, @floatFromInt(reach));
    return near * (if (dy < 12) @as(f32, 1) else 0.5);
}

/// Without seeing the rival's buttons, assume they carry on as they are,
/// except that one standing right under the other player is about to jump.
pub fn guessInput(g: *const Game, who: usize) Input {
    const p = g.players[who];
    const other = g.players[1 - who];
    var in: Input = .{
        .left = p.vx < -4,
        .right = p.vx > 4,
        .run = @abs(p.vx) > 15,
        .jump = !p.ground and p.vy < 0,
    };
    if (p.ground and other.ground and p.floor_stun == 0) {
        const from = nav.below(nav.centerX(p.x), @divFloor(p.y, 16));
        const target = nav.below(nav.centerX(other.x), @divFloor(other.y, 16));
        if (nav.underneath(from, target)) in.jump = true;
    }
    return in;
}

/// Situations this alike are not worth exploring twice.
fn situation(g: *const Game) u64 {
    var key: u64 = @backingInt(g.phase);
    for (g.players) |p| {
        key = key << 1 | @intFromBool(p.big);
    }
    const p = g.players[1];
    const q = g.players[0];
    for ([_]i32{
        @divFloor(p.x, 48),
        @divFloor(p.y, 48),
        @divFloor(p.vx, 6),
        @divFloor(p.vy, 12),
        @divFloor(q.x, 64),
        @divFloor(q.y, 64),
        p.coins,
        q.coins,
        @as(i32, @intCast(g.defeated)) * 4 + g.pow_uses,
    }) |v| key = (key ^ @as(u32, @bitCast(v))) *% 0x9E3779B97F4A7C15;
    return key;
}

/// The game as a person sees it: no random seed or arrival schedule, no
/// buried block, and nothing still inside a pipe.
pub fn perceive(g: *const Game, self: usize) Game {
    const blank: Game = .{};
    var seen = g.*;
    seen.forecast = true;
    seen.rng = 0;
    seen.pipe_age = blank.pipe_age;
    seen.spawn_timer = 0;
    seen.spawn_clock = 0;
    seen.spawned = 0;
    seen.item_meter = 0;
    seen.mushroom_odds = 0;
    seen.pending_coins = 0;
    seen.coin_timer = 0;
    seen.pow_respawn = 0;
    seen.pow_block_x = blank.pow_block_x;
    seen.pow_block_y = blank.pow_block_y;
    seen.particles = blank.particles;
    seen.dust = blank.dust;
    seen.players[1 - self].last_jump = false;
    for (&seen.actors) |*a| {
        const x = @divFloor(a.x, 16);
        // The pipes are 32 pixels wide, so less than half of it shows.
        if (a.pipe_timer > 0 and (x < 24 or x > 216)) a.* = .{};
    }
    return seen;
}
