//! Battle rules, physics, and frozen cartridge observations.
const std = @import("std");
const battle = @import("battle");
const sim = battle.game;
const Game = sim.Game;
const Actor = sim.Actor;
const Player = sim.Player;
const Phase = sim.Phase;
const State = sim.State;
const Input = sim.Input;
const Sound = sim.Sound;
const PowContact = sim.PowContact;
const powInteraction = sim.powInteraction;
const playerFloorProbe = sim.playerFloorProbe;
const powInset = sim.powInset;

test "POW flips grounded enemies and expires after three hits" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;

    const a = g.addActor(0, false).?;
    a.pipe_timer = 0;
    a.age = 40;
    a.ground = true;

    g.hitPow();
    try std.testing.expectEqual(State.flipped, a.state);
    g.hitPow();
    g.hitPow();
    g.hitPow();
    try std.testing.expectEqual(@as(u8, 3), g.pow_uses);
}

test "defeating an enemy queues a pipe coin, collecting five wins a round" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.tick = 1; // Next contact pass checks slot zero.
    g.players[0].x = 64 * 16;
    g.players[0].coins = 4;

    const a = g.addActor(19, false).?;
    a.x = 64 * 16;
    a.y = 160 * 16;
    a.pipe_timer = 0;
    a.age = 50;

    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u8, 5), g.players[0].coins);
    try std.testing.expectEqual(Phase.round_end, g.phase);
    try std.testing.expectEqual(@as(u8, 1), g.wins[0]);
}

test "large players shrink, small players lose; five round wins end match" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.tick = 1; // Next contact pass checks slot zero.

    const a = g.addActor(0, false).?;
    a.pipe_timer = 0;
    a.age = 50;
    a.x = g.players[0].x;
    a.y = g.players[0].y;

    g.update(.{ .{}, .{} });
    try std.testing.expect(!g.players[0].big);

    g.players[0].invincible = 0;
    g.wins[1] = 4;
    g.update(.{ .{}, .{} }); // Player contacts alternate by slot/frame.
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(Phase.match_end, g.phase);
}

test "jump reaches underside of lower platform and horizontal movement wraps" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.players[0].x = 40 * 16;
    g.players[0].y = 208 * 16;

    for (0..60) |_| g.update(.{ .{ .jump = true }, .{} });
    try std.testing.expect(g.bump_y == 160);

    g.players[0].x = 255 * 16;
    g.players[0].vx = 29;
    for (0..20) |_| g.update(.{ .{ .right = true, .run = true }, .{} });
    try std.testing.expect(g.players[0].x < 100 * 16);
}

test "pause freezes simulation and deterministic soak stays bounded" {
    var a: Game = .{};
    var b: Game = .{};
    var bots = [2]battle.bot.Bot{ .{ .self = 0 }, .{ .self = 1 } };
    a.start();
    b.start();
    for (0..18000) |_| {
        const inputs = [2]Input{ bots[0].update(&a), bots[1].update(&a) };
        a.update(inputs);
        b.update(inputs);
        if (a.phase == .round_end) {
            a.timer = 0;
            b.timer = 0;
            a.activate();
            b.activate();
        }
        if (a.phase == .match_end) {
            a.start();
            b.start();
        }
    }

    try std.testing.expectEqual(a.players, b.players);
    try std.testing.expectEqual(a.actors, b.actors);

    a.phase = .playing;
    a.pause();
    const tick = a.tick;
    a.update(.{ .{ .right = true }, .{} });
    try std.testing.expectEqual(tick, a.tick);
}

test "pause menu resumes, restarts, or exits to the title" {
    var g: Game = .{ .bot = true };
    g.start();
    g.phase = .playing;
    g.round = 3;

    g.pause();
    try std.testing.expectEqual(Phase.paused, g.phase);
    try std.testing.expectEqual(sim.PauseOption.resume_game, g.pause_menu);
    g.activate();
    try std.testing.expectEqual(Phase.playing, g.phase);

    g.pause();
    g.navigate(-1);
    try std.testing.expectEqual(sim.PauseOption.main_menu, g.pause_menu);
    g.navigate(1);
    g.navigate(1);
    try std.testing.expectEqual(sim.PauseOption.restart_game, g.pause_menu);
    g.activate();
    try std.testing.expectEqual(Phase.ready, g.phase);
    try std.testing.expectEqual(@as(u16, 1), g.round);
    try std.testing.expect(g.bot);

    g.pause();
    try std.testing.expectEqual(sim.PauseOption.resume_game, g.pause_menu);
    g.navigate(-1);
    g.activate();
    try std.testing.expectEqual(Phase.title, g.phase);

    g.phase = .playing;
    g.pause();
    g.pause();
    try std.testing.expectEqual(Phase.playing, g.phase);
}

test "the death sequence pauses, but the results screen does not" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.killPlayer(0);
    try std.testing.expectEqual(Phase.round_end, g.phase);
    try std.testing.expect(g.canPause());

    g.pause();
    try std.testing.expectEqual(Phase.paused, g.phase);
    const frozen = g.timer;
    for (0..60) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(frozen, g.timer);
    g.pause();
    try std.testing.expectEqual(Phase.round_end, g.phase);

    while (g.timer > 16) g.update(.{ .{}, .{} });
    try std.testing.expect(!g.canPause());
    g.pause();
    try std.testing.expectEqual(Phase.round_end, g.phase);

    g.phase = .title;
    try std.testing.expect(!g.canPause());
}

test "enemies emerge from pipes and remain on arena floors" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    for (0..1200) |_| {
        g.players[0].invincible = 60000;
        g.players[1].invincible = 60000;
        g.update(.{ .{}, .{} });
    }

    var count: usize = 0;
    for (g.actors) |a| if (a.active) {
        count += 1;
        try std.testing.expect(a.y <= 208 * 16);
    };
    try std.testing.expect(count >= 3);
}

test "a floor bump then contact defeats a spiny and emits a pipe coin" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.tick = 1; // Next contact pass checks slot zero.
    const a = g.addActor(0, false).?;
    a.pipe_timer = 0;
    a.age = 80;
    a.x = 64 * 16;
    a.y = 160 * 16;
    a.ground = true;

    g.bump(72 * 16, 160);
    try std.testing.expectEqual(State.flipped, a.state);

    g.players[0].x = 64 * 16;
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.dead, a.state);
    try std.testing.expectEqual(@as(u32, 1), g.defeated);

    var found = false;
    for (0..60) |_| {
        g.update(.{ .{}, .{} });
        for (g.actors) |obj| if (obj.active and obj.kind == 19) {
            found = true;
        };
    }
    try std.testing.expect(found);
    try std.testing.expectEqual(@as(u8, 0), g.players[0].coins);
}

test "a coin hops when the block under it is struck" {
    const Case = struct { x: i32, y: i32, pipe: u8, hops: bool };
    const cases = [_]Case{
        .{ .x = 60, .y = 160, .pipe = 0, .hops = true }, // Leftmost center on the block.
        .{ .x = 75, .y = 160, .pipe = 0, .hops = true }, // Rightmost.
        .{ .x = 82, .y = 160, .pipe = 0, .hops = false }, // On the next block.
        .{ .x = 68, .y = 96, .pipe = 0, .hops = false }, // On the platform above.
        .{ .x = 68, .y = 160, .pipe = 40, .hops = false }, // Still inside a pipe.
    };
    for (cases) |case| {
        var g: Game = .{ .phase = .playing };
        for (&g.players) |*p| p.x = 200 * 16;
        const coin = g.addActor(19, false).?;
        coin.x = case.x * 16;
        coin.y = case.y * 16;
        coin.vx = 0;
        coin.pipe_timer = case.pipe;

        g.bump(72 * 16, 160);
        var top = coin.y;
        for (0..40) |_| {
            g.update(.{ .{}, .{} });
            top = @min(top, coin.y);
        }
        try std.testing.expectEqual(@as(i32, if (case.hops) 17 * 16 else 0), case.y * 16 - top);

        // It lands where it stood, once, and stays collectible.
        try std.testing.expect(coin.active and coin.ground);
        try std.testing.expectEqual(case.y * 16, coin.y);
    }
}

/// An item on the lower left platform, with both players out of its way.
fn placeItem(g: *Game, kind: u8, x: i32, left: bool) *Actor {
    for (&g.players) |*p| p.x = 200 * 16;
    const item = g.addActor(kind, left).?;
    item.x = x * 16;
    item.y = 160 * 16;
    item.pipe_timer = 0;
    return item;
}

/// Runs until an item has hopped and landed, and returns the hop's height in pixels.
fn hop(g: *Game, item: *const Actor) i32 {
    var top = item.y;
    for (0..40) |_| {
        g.update(.{ .{}, .{} });
        top = @min(top, item.y);
    }
    return 160 - @divFloor(top, 16);
}

test "a struck block slows a coin without turning it" {
    for ([_]bool{ false, true }) |left| {
        var g: Game = .{ .phase = .playing };
        const coin = placeItem(&g, 19, 68, left);
        const dir: i32 = if (left) -1 else 1;
        try std.testing.expectEqual(dir * 10, coin.vx);

        g.bump(72 * 16, 160);
        try std.testing.expectEqual(@as(i32, 17), hop(&g, coin));
        try std.testing.expect(coin.ground);
        try std.testing.expectEqual(dir * 6, coin.vx);
        try std.testing.expectEqual(left, coin.facing_left);

        // A second hit tosses it again but slows it no further.
        g.bump(coin.x + 4 * 16, 160);
        try std.testing.expectEqual(@as(i32, 17), hop(&g, coin));
        try std.testing.expectEqual(dir * 6, coin.vx);
    }
}

test "a coin rolling onto a block still raised hops too" {
    var g: Game = .{ .phase = .playing };
    const coin = placeItem(&g, 19, 78, true); // Two pixels right of the block.
    g.bump(72 * 16, 160);
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(i32, -10), coin.vx);
    try std.testing.expectEqual(@as(i32, 17), hop(&g, coin));
    try std.testing.expectEqual(@as(i32, -6), coin.vx);
}

test "a struck block turns a mushroom around at the same speed" {
    for ([_]u8{ 16, 17 }) |kind| for ([_]bool{ false, true }) |left| {
        // Either foot over the block is enough.
        for ([_]i32{ 54, 64, 74 }) |x| {
            var g: Game = .{ .phase = .playing };
            const mushroom = placeItem(&g, kind, x, left);
            const vx = mushroom.vx;
            g.bump(72 * 16, 160);
            try std.testing.expectEqual(@as(i32, 17), hop(&g, mushroom));
            try std.testing.expectEqual(-vx, mushroom.vx);
            try std.testing.expectEqual(!left, mushroom.facing_left);
        }

        var g: Game = .{ .phase = .playing };
        const mushroom = placeItem(&g, kind, 40, left);
        const vx = mushroom.vx;
        g.bump(8 * 16, 160);
        try std.testing.expectEqual(@as(i32, 0), hop(&g, mushroom));
        try std.testing.expectEqual(vx, mushroom.vx);
    };
}

test "a POW tosses coins and mushrooms on the ground without steering them" {
    for ([_]u8{ 16, 17, 19 }) |kind| {
        var g: Game = .{ .phase = .playing };
        const item = placeItem(&g, kind, 40, false);
        const vx = item.vx;
        g.update(.{ .{}, .{} });
        g.hitPow();
        try std.testing.expectEqual(@as(i32, 17), hop(&g, item));
        try std.testing.expect(item.active and item.ground);
        try std.testing.expectEqual(vx, item.vx);

        // Items still inside a pipe are out of reach.
        var h: Game = .{ .phase = .playing };
        const hidden = placeItem(&h, kind, 40, false);
        hidden.pipe_timer = 60;
        h.hitPow();
        try std.testing.expectEqual(@as(i32, 0), hop(&h, hidden));
    }
}

test "crab requires two bumps and mystery mushroom swaps unequal sizes" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.tick = 1; // Next contact pass checks slot zero.
    const a = g.addActor(2, false).?;
    a.pipe_timer = 0;
    a.age = 80;
    a.x = 64 * 16;
    a.y = 160 * 16;
    a.ground = true;

    g.bump(72 * 16, 160);
    try std.testing.expectEqual(State.walking, a.state);

    a.vy = 0; // The second hit occurs after landing.
    a.ground = true;
    g.bump(72 * 16, 160);
    try std.testing.expectEqual(State.flipped, a.state);

    a.active = false;
    g.players[0].big = false;
    const mushroom = g.addActor(17, false).?;
    mushroom.pipe_timer = 0;
    mushroom.age = 80;
    mushroom.x = 64 * 16;
    mushroom.y = 160 * 16;
    g.update(.{ .{}, .{} });
    try std.testing.expect(g.players[0].big);
    try std.testing.expect(!g.players[1].big);
}

test "Koopa stomp produces upright shell, and kicks bump enemies without coins" {
    var g: Game = .{ .phase = .playing };
    const koopa = g.addActor(10, false).?;
    try std.testing.expectEqual(@as(usize, 11), g.actorSlot(koopa));
    koopa.pipe_timer = 0;
    koopa.x = 64 * 16;
    koopa.y = 160 * 16;

    g.players[0].y = 147 * 16;
    g.players[0].vy = 5;
    g.players[0].ground = false;
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.flipped, koopa.state);
    try std.testing.expect(koopa.shell_upright);
    try std.testing.expectEqual(@as(u8, 16), koopa.stomp_grace);

    g.players[0].x = 200 * 16;
    for (0..16) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.flipped, koopa.state);

    g.tick = 0;
    g.players[0].x = koopa.x;
    g.players[0].y = koopa.y;
    g.players[0].vy = 0;
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.shell, koopa.state);
    try std.testing.expect(koopa.shell_upright);

    const spiny = g.addActor(0, false).?;
    spiny.pipe_timer = 0;
    spiny.x = koopa.x + (if (koopa.vx > 0) @as(i32, 10) else -10) * 16;
    spiny.y = koopa.y;
    spiny.ground = true;
    g.tick = 1; // Shell slot 11 resolves pairs on the next frame.
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.walking, spiny.state);
    try std.testing.expect(spiny.vy < 0);
    try std.testing.expectEqual(@as(u32, 0), g.defeated);
    try std.testing.expectEqual(@as(u8, 0), g.pending_coins);
}

test "ROM cadence: first caption 232 ticks, first spawn 256, pipes 48" {
    var g: Game = .{};
    g.start();
    try std.testing.expectEqual(@as(u16, 232), g.timer);

    for (0..255) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u32, 0), g.spawned);
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u32, 1), g.spawned);
    try std.testing.expectEqual(@as(u8, 48), g.actors[3].pipe_timer);

    const x = g.actors[3].x;
    for (0..48) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u8, 0), g.actors[3].pipe_timer);
    try std.testing.expectEqual(@as(u32, 48 * 6), @as(u32, @intCast(@abs(g.actors[3].x - x))));

    g.round = 2;
    g.nextRound();
    try std.testing.expectEqual(@as(u16, 136), g.timer);
}

test "ROM recovery: 255 half-rate counts, then next speed tier" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    const a = g.addActor(0, false).?;
    a.pipe_timer = 0;
    a.x = 100 * 16;
    a.y = 96 * 16;
    a.ground = true;

    g.bump(108 * 16, 96);
    try std.testing.expectEqual(@as(u16, 510), a.timer);

    g.players[0].invincible = 60000;
    g.players[1].invincible = 60000;
    for (0..509) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.flipped, a.state);
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.walking, a.state);
    try std.testing.expectEqual(@as(i32, 10), a.speed);
}

test "POW waits for its hidden platform block and rebuilds in three eight-frame steps" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.hitPow();
    g.hitPow();
    g.hitPow();

    for (0..1000) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u8, 3), g.pow_uses);
    try std.testing.expectEqual(@as(u16, 0), g.pow_respawn);

    g.bump((g.pow_block_x + 8) * 16, g.pow_block_y);
    try std.testing.expectEqual(@as(u16, 24), g.pow_respawn);
    for (0..8) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u8, 2), g.pow_uses);
    for (0..16) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u8, 0), g.pow_uses);
}

test "head collision stalls before falling and a fourth Koopa stomp does not award a coin" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.players[0].x = 48 * 16;
    g.players[0].y = 208 * 16;
    for (0..30) |_| {
        g.update(.{ .{ .jump = true }, .{} });
        if (g.players[0].ceiling_pause > 1) break;
    }
    try std.testing.expect(g.players[0].ceiling_pause > 1);

    const y = g.players[0].y;
    g.update(.{ .{ .jump = true }, .{} });
    try std.testing.expectEqual(y, g.players[0].y);

    g.players[0].ceiling_pause = 0;
    g.players[0].y = 160 * 16;
    const a = g.addActor(10, false).?;
    a.pipe_timer = 0;
    a.x = g.players[0].x;
    a.y = 160 * 16;
    a.state = .flipped;
    a.timer = 300;
    a.hits = 4;
    g.tick = 0;
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.shell, a.state);
    try std.testing.expectEqual(@as(u8, 0), g.pending_coins);
}

test "240 observed ROM frames agree on position and velocity" {
    const reference = @import("fixtures/rom_reference.zig");
    for (reference.traces, 0..) |trace, i| {
        var g: Game = .{};
        g.start();
        g.phase = .playing;
        for (trace) |expected| {
            g.update(.{ .{ .right = i != 2, .run = i == 1, .jump = i == 2 }, .{} });
            const p = g.players[0];
            try std.testing.expectEqual(
                expected,
                [4]i32{ @divFloor(p.x, 16), @divFloor(p.y, 16) - 32, p.vx, p.vy },
            );
        }
    }
}

test "all 732 observed POW contacts agree for both sizes and three charges" {
    for (@import("fixtures/pow_reference.zig").cases) |row| {
        var g: Game = .{ .phase = .playing, .pow_uses = row.used };
        g.players[0] = .{
            .x = 120 * 16,
            .y = (row.top + 32) * 16,
            .vy = row.vy,
            .big = row.big,
            .ground = false,
            .last_jump = true,
        };
        g.update(.{ .{ .jump = row.vy < 0 }, .{} });
        const p = g.players[0];
        try std.testing.expectEqual(row.hit, g.pow_uses != row.used);
        try std.testing.expectEqual(row.ground, p.pow_ground);
        try std.testing.expectEqual(row.after_top, @divFloor(p.y, 16) - 32);
        try std.testing.expectEqual(row.after_vy, p.vy);
    }
}

test "POW supports jumping at each size and rejects contacts beyond its narrow edge" {
    try std.testing.expectEqual(
        PowContact.standing,
        powInteraction(.{ .x = 120 * 16, .y = 156 * 16, .big = true, .crouch = true, .vy = 16 }, 2),
    );

    for (0..3) |used| {
        var g: Game = .{ .phase = .playing, .pow_uses = @intCast(used) };
        g.players[0] = .{
            .x = 120 * 16,
            .y = (152 + powInset(@intCast(used))) * 16,
            .pow_ground = true,
            .pow_inset = powInset(@intCast(used)),
            .last_jump = false,
        };
        g.update(.{ .{ .jump = true }, .{} });
        try std.testing.expect(g.players[0].vy < 0);
        var p = g.players[0];
        p.x = 133 * 16;
        p.y = 187 * 16;
        p.vy = -16;
        try std.testing.expectEqual(PowContact.none, powInteraction(p, @intCast(used)));
    }
}

test "players pass bottom pipes and pipe occupants resist damage bumps and POW" {
    var g: Game = .{ .phase = .playing };
    g.players[0] = .{ .x = 216 * 16, .y = 208 * 16, .vx = 29 };
    for (0..16) |_| g.update(.{ .{ .right = true, .run = true }, .{} });
    try std.testing.expectEqual(@as(i32, 245 * 16), @mod(g.players[0].x, 256 * 16));

    const a = g.addActor(0, false).?;
    a.x = g.players[0].x;
    a.y = 208 * 16;
    a.ground = true;
    a.pipe_timer = 1;
    g.bump(a.x + 8 * 16, 208);
    g.hitPow();
    try std.testing.expectEqual(State.walking, a.state);

    g.players[0].stun = 0;
    g.update(.{ .{}, .{} });
    try std.testing.expect(g.players[0].big);

    // A shell cannot defeat another enemy while its pipe timer is active.
    try std.testing.expectEqual(@as(u8, 0), a.pipe_timer);
    a.x = 64 * 16;
    a.y = 160 * 16;
    const shell = g.addActor(10, false).?;
    shell.pipe_timer = 0;
    shell.state = .shell;
    shell.x = a.x;
    shell.y = a.y;
    shell.vx = 32;
    g.moveActor(shell);
    try std.testing.expectEqual(State.walking, a.state);
}

test "two block bumps retain complete independent trajectories" {
    var g: Game = .{ .phase = .playing };
    g.bump(72 * 16, 96);
    g.bump(184 * 16, 96);
    try std.testing.expectEqual(@as(i32, 64), g.bumps[0].x);
    try std.testing.expectEqual(@as(i32, 176), g.bumps[1].x);

    const observed = [_]i32{ 2, 4, 6, 7, 7, 8, 8, 8, 7, 6, 5, 4, 2 };
    for (observed, 0..) |lift, tick| {
        try std.testing.expectEqual(lift, g.bumps[0].lift());
        try std.testing.expectEqual(lift, g.bumps[1].lift());
        try std.testing.expectEqual(@as(u8, @intCast(13 - tick)), g.bumps[0].timer);
        g.update(.{ .{}, .{} });
    }
    try std.testing.expectEqual(@as(u8, 0), g.bumps[0].timer);
}

test "skidding creates stationary four phase dust and normal walking does not" {
    var g: Game = .{ .phase = .playing, .tick = 3 };
    g.players[0].vx = 29;
    g.update(.{ .{ .left = true }, .{} });
    try std.testing.expect(g.players[0].skidding);
    try std.testing.expectEqual(@as(u8, 19), g.dust[0].life);

    const x = g.dust[0].x;
    const y = g.dust[0].y;
    for (0..20) |_| g.update(.{ .{ .right = true }, .{} });
    try std.testing.expectEqual(@as(u8, 0), g.dust[0].life);
    try std.testing.expectEqual(x, g.dust[0].x);
    try std.testing.expectEqual(y, g.dust[0].y);
}

test "duck jump agrees with eight observed cartridge frames and retains its pose in air" {
    var g: Game = .{ .phase = .playing };
    const observed = [_][2]i32{
        .{ 123, -61 }, .{ 120, -59 }, .{ 116, -57 }, .{ 112, -55 },
        .{ 109, -53 }, .{ 106, -51 }, .{ 102, -49 }, .{ 99, -47 },
    };
    for (observed) |row| {
        g.update(.{ .{ .down = true, .jump = true }, .{} });
        try std.testing.expectEqual(
            row,
            [2]i32{ @divFloor(g.players[0].y, 16) - 32, g.players[0].vy },
        );
        try std.testing.expect(g.players[0].crouch);
    }

    g.update(.{ .{ .jump = true }, .{} });
    try std.testing.expect(g.players[0].crouch);
}

fn cartridgeState(a: Actor) i32 {
    return if (!a.active) 0 else switch (a.state) {
        .walking => 1,
        .flipped => 2,
        .dead => 3,
        .shell => 4,
    };
}

fn observedActor(a: Actor) [6]i32 {
    return .{
        cartridgeState(a),
        @mod(@divFloor(a.x, 16), 256),
        @divFloor(a.y, 16) - 16,
        a.vx,
        a.vy,
        a.pipe_timer,
    };
}

test "Fighter Fly agrees with all 160 observed hop frames" {
    const reference = @import("fixtures/round_reference.zig");
    var g: Game = .{ .phase = .playing, .tick = reference.initial_frame };
    g.actors[0] = .{
        .active = true,
        .kind = 3,
        .x = 112 * 16,
        .y = 96 * 16,
        .vx = 6,
        .pipe_timer = 0,
        .ground = true,
    };

    for (reference.fly, 0..) |row, tick| {
        g.spawn_clock = 0;
        g.update(.{ .{}, .{} });
        const a = g.actors[0];
        const actual = [5]i32{
            @divFloor(a.x, 16),
            @divFloor(a.y, 16) - 16,
            a.vx,
            a.vy,
            a.hop_wait,
        };
        if (!std.mem.eql(i32, &row, &actual)) std.debug.print("fly frame {d}\n", .{tick});
        try std.testing.expectEqual(row, actual);
    }
}

test "twelve full pipe return traces retain original position velocity timer and state" {
    const reference = @import("fixtures/round_reference.zig");
    for (reference.pipes) |trace| {
        var g: Game = .{
            .phase = .playing,
            .tick = reference.initial_frame,
            .pipe_age = reference.pipe_age,
        };
        const speed: i32 = if (trace.fast) 32 else 6;
        g.actors[0] = .{
            .active = true,
            .kind = trace.kind,
            .x = @as(i32, if (trace.right) 208 else 78) * 16,
            .y = 208 * 16,
            .vx = if (trace.right) speed else -speed,
            .facing_left = !trace.right,
            .pipe_timer = 0,
            .ground = true,
            .state = if (trace.state == 4) .shell else .walking,
        };

        for (&g.players) |*p| p.invincible = 60000;
        for (trace.rows, 0..) |row, tick| {
            g.spawn_clock = 0;
            g.update(.{ .{}, .{} });
            const actual = observedActor(g.actors[0]);
            if (!std.mem.eql(i32, &row, &actual)) std.debug.print(
                "pipe kind {d} state {d} right {} fast {} frame {d}\n",
                .{ trace.kind, trace.state, trace.right, trace.fast, tick },
            );
            try std.testing.expectEqual(row, actual);
        }
    }
}

test "sixteen original enemy pairs agree over twelve consecutive frames" {
    const reference = @import("fixtures/round_reference.zig");
    for (reference.pairs) |trace| {
        var g: Game = .{ .phase = .playing, .tick = reference.initial_frame };
        g.actors[0] = .{
            .active = true,
            .kind = trace.kind,
            .x = 116 * 16,
            .y = 96 * 16,
            .vx = -6,
            .facing_left = true,
            .pipe_timer = 0,
            .ground = true,
            .state = if (trace.flipped) .flipped else .walking,
            .timer = if (trace.flipped) 200 else 0,
        };
        g.actors[1] = .{
            .active = true,
            .kind = if (trace.shell) 10 else 0,
            .x = 104 * 16,
            .y = 96 * 16,
            .vx = if (trace.shell) 32 else 6,
            .pipe_timer = 0,
            .ground = true,
            .state = if (trace.shell) .shell else .walking,
        };

        for (&g.players) |*p| p.invincible = 60000;
        for (trace.rows, 0..) |row, tick| {
            g.spawn_clock = 0;
            g.update(.{ .{}, .{} });
            var actual: [16]i32 = undefined;
            for (0..2) |n| {
                const a = g.actors[n];
                const values = [8]i32{
                    cartridgeState(a),
                    @divFloor(a.x, 16),
                    @divFloor(a.y, 16) - 16,
                    a.vx,
                    a.vy,
                    a.pair_cooldown,
                    a.contact_lock,
                    @intFromBool(a.turning),
                };
                @memcpy(actual[n * 8 ..][0..8], &values);
            }
            if (!std.mem.eql(i32, &row, &actual)) std.debug.print(
                "pair kind {d} shell {} flipped {} frame {d}\n",
                .{ trace.kind, trace.shell, trace.flipped, tick },
            );
            try std.testing.expectEqual(row, actual);
        }

        try std.testing.expectEqual(@as(u32, 0), g.defeated);
        try std.testing.expectEqual(@as(u8, 0), g.pending_coins);
    }
}

test "player death agrees with 169 observed frames including freeze flight and exit delay" {
    const reference = @import("fixtures/round_reference.zig");
    var g: Game = .{ .phase = .playing };
    g.killPlayer(0);

    for (reference.death, 0..) |row, tick| {
        if (tick > 0) g.update(.{ .{}, .{} });
        const p = g.players[0];
        const actual = [4]i32{ if (p.gone) 0 else 2, @divFloor(p.y, 16) - 32, p.vy, p.death_delay };
        if (!std.mem.eql(i32, &row, &actual)) std.debug.print("death frame {d}\n", .{tick});
        try std.testing.expectEqual(row, actual);
    }

    try std.testing.expectEqual(@as(u16, 16), g.timer);
}

test "floor bump and POW bounce match the original player traces" {
    const reference = @import("fixtures/round_reference.zig");
    for (0..2) |mode| {
        var g: Game = .{ .phase = .playing };
        const trace = if (mode == 0) &reference.floor_bounce else &reference.pow_bounce;
        if (mode == 0) g.players[1] = .{ .x = 64 * 16, .y = 208 * 16 } else g.pow_timer = 16;

        for (trace, 0..) |row, tick| {
            g.update(.{ .{}, .{ .jump = mode == 0 } });
            const p = g.players[0];
            const actual = [5]i32{
                @divFloor(p.x, 16),
                @divFloor(p.y, 16) - 32,
                p.vx,
                p.vy,
                p.floor_stun,
            };
            if (!std.mem.eql(i32, &row, &actual)) std.debug.print(
                "bounce mode {d} frame {d}\n",
                .{ mode, tick },
            );
            try std.testing.expectEqual(row, actual);
        }
    }
}

test "five Koopa stomp recoveries agree on orientation and fourth-recovery speed" {
    const reference = @import("fixtures/round_reference.zig");
    var g: Game = .{ .phase = .playing };
    const a = g.addActor(10, false).?;
    for (reference.koopa_cycles) |row| {
        a.state = .walking;
        a.x = 112 * 16;
        a.y = 96 * 16;
        a.vy = 0;
        a.pipe_timer = 0;
        a.stomp_grace = 0;
        g.players[0] = .{ .x = 112 * 16, .y = 91 * 16, .vy = 5, .ground = false };
        g.tick = 114;
        g.update(.{ .{}, .{} });
        try std.testing.expectEqual(row[0], cartridgeState(a.*));
        try std.testing.expectEqual(row[1], @as(i32, if (a.shell_upright) 128 else 0));
        try std.testing.expectEqual(row[2], @as(i32, a.koopa_cycle));

        a.timer = 0;
        g.players[0] = .{ .x = 64 * 16, .invincible = 60000 };
        g.update(.{ .{}, .{} });
        try std.testing.expectEqual(row[3], cartridgeState(a.*));
        try std.testing.expectEqual(row[4], a.vx);
        try std.testing.expectEqual(row[5], @as(i32, a.koopa_cycle));
    }

    a.state = .walking;
    a.pipe_timer = 0;
    a.ground = true;
    a.vy = 0;
    g.hitPow();
    try std.testing.expectEqual(State.flipped, a.state);
    try std.testing.expect(!a.shell_upright);
}

test "all 41 observed floor-bump edge probes agree on knockback and stun" {
    const reference = @import("fixtures/round_reference.zig");
    for (reference.bounce_grid) |row| {
        var g: Game = .{ .phase = .playing };
        g.players[0].x = row[0] * 16;
        g.bump(72 * 16, 160);
        g.update(.{ .{}, .{} });
        const p = g.players[0];
        try std.testing.expectEqual(
            [3]i32{ row[1], row[2], row[3] },
            [3]i32{ p.vx, p.vy, p.floor_stun },
        );
    }
}

test "battle slot pools retain coins below the reserved Koopa and stop full normal spawns" {
    var g: Game = .{ .phase = .playing, .spawn_clock = 256 };
    for (0..4) |slot| g.actors[slot] = .{ .active = true, .kind = 19 };
    g.spawn();
    try std.testing.expectEqual(@as(u32, 0), g.spawned);

    g.actors[3].active = false;
    g.spawn();
    try std.testing.expectEqual(@as(u32, 1), g.spawned);
    try std.testing.expectEqual(@as(u8, 0), g.actors[3].kind);

    const boo = g.battleActor(7).?;
    const item = g.battleActor(16).?;
    const koopa = g.battleActor(10).?;
    try std.testing.expectEqual(@as(usize, 6), g.actorSlot(boo));
    try std.testing.expectEqual(@as(usize, 8), g.actorSlot(item));
    try std.testing.expectEqual(@as(usize, 11), g.actorSlot(koopa));

    g.actors[0] = .{ .active = true, .kind = 0, .state = .dead, .y = 240 * 16 };
    g.moveActor(&g.actors[0]);
    try std.testing.expect(g.actors[0].active);
    try std.testing.expectEqual(@as(u8, 19), g.actors[0].kind);
    try std.testing.expectEqual(@as(u8, 32), g.actors[0].pipe_timer);
    try std.testing.expectEqual(@as(u8, 0), g.pending_coins);
}

fn pvpObserved(g: *const Game) [2][8]i32 {
    var result: [2][8]i32 = undefined;
    for (g.players, 0..) |p, n| result[n] = .{
        @mod(@divFloor(p.x, 16), 256),
        @mod(@divFloor(p.y, 16) - 32, 256),
        p.vx,
        p.vy,
        p.floor_stun,
        if (p.facing_left) 2 else 1,
        @intFromBool(p.crouch),
        if (p.contact_ground or p.pow_ground) 4 else 0,
    };
    return result;
}

fn pvpInitial(spec: @import("fixtures/pvp_reference.zig").Initial) Game {
    return .{
        .phase = .playing,
        .player_contact_cooldown = spec.cool,
        .players = .{
            .{
                .x = spec.x0 * 16,
                .y = (spec.y0 + 32) * 16,
                .vx = spec.vx0,
                .vy = spec.vy0,
                .big = spec.big0,
                .crouch = spec.duck0,
                .ground = false,
                .invincible = spec.inv,
            },
            .{
                .x = spec.x1 * 16,
                .y = (spec.y1 + 32) * 16,
                .vx = spec.vx1,
                .vy = spec.vy1,
                .big = spec.big1,
                .crouch = spec.duck1,
                .ground = false,
                .invincible = spec.inv,
                .facing_left = true,
            },
        },
    };
}

fn pvpExpected(raw: [2][8]i32) [2][8]i32 {
    var result = raw;
    for (&result) |*row| {
        row[6] = @intFromBool(row[6] != 0);
        row[7] &= 4;
    }
    return result;
}

test "945 original player contact cases agree after the player physics pass" {
    for (@import("fixtures/pvp_reference.zig").grid, 0..) |row, number| {
        var g = pvpInitial(row.initial);
        for (&g.players, 0..) |*p, n| {
            const pre = row.before.players[n];
            p.x = pre[0] * 16;
            p.y = (pre[1] + 32) * 16;
            p.vx = pre[2];
            p.vy = pre[3];
            p.floor_stun = @intCast(pre[4]);
            p.facing_left = pre[5] == 2;
            p.crouch = pre[6] != 0;
            p.ground = pre[7] & 4 != 0;
            p.contact_ground = playerFloorProbe(p.*);
            p.pow_ground = pre[7] & 4 != 0 and !p.contact_ground;
        }

        g.playerContact();
        const expected = pvpExpected(row.after.players);
        const actual = pvpObserved(&g);
        if (!std.meta.eql(expected, actual)) std.debug.print("PVP grid case {d}\n", .{number});
        try std.testing.expectEqual(expected, actual);
        try std.testing.expectEqual(row.after.cooldown, g.player_contact_cooldown);
    }
}

test "fourteen original forty-frame player-contact traces agree" {
    for (@import("fixtures/pvp_reference.zig").traces, 0..) |trace, number| {
        var g = pvpInitial(trace.initial);
        for (trace.frames, 0..) |row, tick| {
            g.update(.{ .{}, .{} });
            const expected = pvpExpected(row.players);
            const actual = pvpObserved(&g);
            if (!std.meta.eql(expected, actual)) std.debug.print(
                "PVP trace {d} frame {d}\n",
                .{ number, tick },
            );
            try std.testing.expectEqual(expected, actual);
            try std.testing.expectEqual(row.cooldown, g.player_contact_cooldown);
        }
    }
}

test "Koopa shells can be kicked during either player's temporary invincibility" {
    for (0..2) |player| for ([_]bool{ false, true }) |upright| {
        var g: Game = .{ .phase = .playing };
        const a = g.addActor(10, false).?;
        a.pipe_timer = 0;
        a.x = g.players[player].x;
        a.y = 160 * 16;
        a.state = .flipped;
        a.timer = 400;
        a.shell_upright = upright;

        g.players[player].invincible = 120;
        g.update(.{ .{}, .{} });
        try std.testing.expectEqual(State.shell, a.state);
        try std.testing.expectEqual(upright, a.shell_upright);
        try std.testing.expectEqual(@as(u8, @intCast(player)), a.owner);
        try std.testing.expect(g.players[player].invincible > 0);
    };
}

test "Continue preserves results during all sixteen exit frames and initializes afterward" {
    for ([_]Phase{ .round_end, .match_end }) |phase| {
        var g: Game = .{ .phase = phase, .timer = 1, .wins = .{ 5, 3 }, .round = 8 };
        g.activate();
        try std.testing.expectEqual(@as(u8, 0), g.result_exit);
        g.update(.{ .{}, .{} });
        g.activate();
        try std.testing.expectEqual(@as(u8, 17), g.result_exit);

        for (0..16) |frame| {
            g.update(.{ .{}, .{} });
            try std.testing.expectEqual(phase, g.phase);
            try std.testing.expectEqual(@as(u8, @intCast(16 - frame)), g.result_exit);
            try std.testing.expectEqual(@as(u16, 8), g.round);
            try std.testing.expectEqual([2]u8{ 5, 3 }, g.wins);
            g.activate(); // Held/repeated confirm cannot skip or restart the panels.
        }

        g.update(.{ .{}, .{} });
        try std.testing.expectEqual(Phase.ready, g.phase);
        try std.testing.expectEqual(@as(u16, if (phase == .match_end) 1 else 9), g.round);
        try std.testing.expectEqual(
            if (phase == .match_end) [2]u8{ 0, 0 } else [2]u8{ 5, 3 },
            g.wins,
        );
    }
}

test "enemy pipe spawns emit no sound and legitimate damage still emits hurt once" {
    var g: Game = .{ .phase = .playing, .spawn_clock = 256 };
    g.spawn();
    try std.testing.expectEqual(@as(u32, 1), g.spawned);
    try std.testing.expectEqual(@as(usize, 0), g.sound_count);

    for ([_]u8{ 0, 2, 3, 7, 10 }) |kind| {
        const a = g.addActor(kind, false).?;
        try std.testing.expectEqual(@as(usize, 0), g.sound_count);
        a.active = false;
    }

    g.actors = @splat(.{});
    const a = g.addActor(0, false).?;
    a.x = g.players[0].x;
    a.y = g.players[0].y;
    // A hidden enemy must not produce a damage sound, either.
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(usize, 0), g.sound_count);

    a.pipe_timer = 0;
    a.pipe_protected = false;
    a.x = g.players[0].x;
    a.y = g.players[0].y;
    g.update(.{ .{}, .{} });
    try std.testing.expectEqualSlices(Sound, &.{.hurt}, g.sounds[0..g.sound_count]);

    g.sound_count = 0;
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(usize, 0), g.sound_count);
}
