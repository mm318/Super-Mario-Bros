//! The computer player: routes, fairness, and strength.
const std = @import("std");
const battle = @import("battle");
const nav = battle.nav;
const sim = battle.game;
const Bot = battle.bot.Bot;
const Game = sim.Game;
const Input = sim.Input;

/// A round in progress into which nothing will arrive.
fn quiet() Game {
    var g: Game = .{ .bot = true };
    g.start();
    g.phase = .playing;
    g.forecast = true;
    return g;
}

fn place(g: *Game, kind: u8, x: i32, y: i32, vx: i32) *sim.Actor {
    const a = g.addActor(kind, vx < 0).?;
    a.x = (x - 8) * 16;
    a.y = y * 16;
    a.vx = vx;
    a.speed = @intCast(@abs(vx));
    a.pipe_timer = 0;
    a.ground = true;
    return a;
}

test "travel estimates follow the arena" {
    const S = struct {
        var map: nav.Map = .{};

        fn time(from: nav.Surface, from_x: i32, to: nav.Surface, to_x: i32) i32 {
            const start = Game{ .players = .{ .{
                .x = (from_x - 8) * 16,
                .y = nav.surfaceY(from) * 16,
            }, .{} } };
            return nav.Start.of(start.players[0]).time(&map, .{ .surface = to, .x = to_x });
        }
    };
    S.map.init();

    // Every platform is reachable from every other, and none costs a fortune.
    const at = [_]i32{ 60, 100, 8, 60, 60 };
    for (std.meta.tags(nav.Surface), at) |from, x| for (std.meta.tags(nav.Surface), at) |to, tx| {
        try std.testing.expect(S.time(from, x, to, tx) < nav.unreachable_ticks);
    };

    // Higher is slower to reach, and dropping is quicker than climbing.
    try std.testing.expect(S.time(.floor, 60, .lower, 60) < S.time(.floor, 60, .middle, 80));
    try std.testing.expect(S.time(.floor, 60, .middle, 80) < S.time(.floor, 60, .top, 60));
    try std.testing.expect(S.time(.top, 60, .floor, 60) < S.time(.floor, 60, .top, 60));

    // The floor and the joined outer platforms wrap; the middle one does not.
    try std.testing.expect(S.time(.floor, 10, .floor, 246) < 30);
    try std.testing.expect(S.time(.top, 10, .top, 246) < 30);
    try std.testing.expect(S.time(.middle, 70, .middle, 186) > 60);
}

test "computer reaches a coin on every platform" {
    // Mario stands still at x 72 on the lower platform.
    const spots = [_]nav.Spot{
        .{ .surface = .floor, .x = 60 },   .{ .surface = .lower, .x = 30 },
        .{ .surface = .lower, .x = 230 },  .{ .surface = .side, .x = 8 },
        .{ .surface = .middle, .x = 100 }, .{ .surface = .top, .x = 40 },
        .{ .surface = .top, .x = 200 },
    };
    for (spots) |spot| {
        var g = quiet();
        var bot: Bot = .{};
        _ = place(&g, 19, spot.x, nav.surfaceY(spot.surface), 0);

        var ticks: u32 = 0;
        while (g.players[1].coins == 0 and ticks < 600) : (ticks += 1) {
            g.update(.{ .{}, bot.update(&g) });
            g.sound_count = 0;
        }
        try std.testing.expectEqual(@as(u8, 1), g.players[1].coins);
        try std.testing.expect(ticks < 240);
    }
}

test "computer overturns an enemy and kicks it away unhurt" {
    var g = quiet();
    var bot: Bot = .{};
    _ = place(&g, 0, 216, 160, -6);
    g.players[1].x = 120 * 16;
    g.players[1].y = 208 * 16;

    for (0..900) |_| {
        g.update(.{ .{}, bot.update(&g) });
        g.sound_count = 0;
        if (g.defeated > 0) break;
    }
    try std.testing.expectEqual(@as(u32, 1), g.defeated);
    try std.testing.expect(g.players[1].big);
}

test "computer acts only on what a person could see" {
    var g: Game = .{ .bot = true };
    var honest: Bot = .{};
    var tempted: Bot = .{};
    g.start();

    for (0..2400) |n| {
        // The same moment with everything hidden from view changed.
        var other = g;
        other.rng = 0xbeef;
        other.spawn_clock +%= 77;
        other.spawned +%= 3;
        other.item_meter +%= 1;
        other.mushroom_odds +%= 5;
        other.pipe_age = .{ g.pipe_age[1], g.pipe_age[0] +% 9 };
        other.pow_block_x = @intCast(n % 16 * 16);
        other.pow_block_y = 96;
        other.players[0].last_jump = !g.players[0].last_jump;
        for (&other.actors) |*a| if (!a.active) {
            a.* = .{ .active = true, .kind = 3, .x = 224 * 16, .pipe_timer = 48 };
            break;
        };

        const input = honest.update(&g);
        try std.testing.expectEqual(input, tempted.update(&other));
        g.update(.{ .{ .right = n % 300 < 150, .jump = n % 90 < 30 }, input });
        g.sound_count = 0;
        if (g.phase == .round_end) {
            g.start();
            g.round = 5;
        }
    }
}

test "lookahead copies never receive arrivals" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.pow_uses = 2;
    _ = place(&g, 0, 40, 160, 6);

    var seen = battle.bot.perceive(&g, 1);
    seen.hitPow();
    try std.testing.expectEqual(@as(i32, -1), seen.pow_block_x);
    for (0..3000) |_| {
        seen.update(.{ .{}, .{} });
        seen.sound_count = 0;
        var active: usize = 0;
        for (seen.actors) |a| active += @intFromBool(a.active);
        try std.testing.expect(active <= 1);
    }
}

test "computer needs time to react and idles outside play" {
    var g = quiet();
    var bot: Bot = .{};
    g.phase = .ready;
    try std.testing.expectEqual(Input{}, bot.update(&g));
    g.phase = .playing;

    // Two games part ways when a coin turns up in one of them.
    var other_bot: Bot = .{};
    for (0..60) |_| {
        const input = bot.update(&g);
        try std.testing.expectEqual(input, other_bot.update(&g));
        g.update(.{ .{}, input });
        g.sound_count = 0;
    }
    var other = g;
    _ = place(&other, 19, 40, 160, 0);
    var ticks: u32 = 0;
    while (ticks < 120) : (ticks += 1) {
        const input = bot.update(&g);
        const other_input = other_bot.update(&other);
        if (!std.meta.eql(input, other_input)) break;
        g.update(.{ .{}, input });
        other.update(.{ .{}, other_input });
        g.sound_count = 0;
        other.sound_count = 0;
    }
    try std.testing.expect(ticks >= 12 and ticks < 120);
}

test "computer leaves a stunned rival time to recover" {
    var g = quiet();
    var bot: Bot = .{};
    var free: u32 = 0;
    for (0..1800) |_| {
        g.update(.{ .{}, bot.update(&g) });
        g.sound_count = 0;
        free += @intFromBool(g.players[0].floor_stun == 0);
    }
    try std.testing.expect(free > 1800 / 2);
}

/// Runs at the nearest thing and jumps on a timer.
fn chase(g: *const Game, i: usize) Input {
    const p = g.players[i];
    var tx: i32 = 128 * 16;
    var ty: i32 = 96 * 16;
    var best: i32 = 100000;
    for (g.actors) |a| {
        if (!a.active or a.state == .dead or a.fire()) continue;
        const distance: i32 = @intCast(@abs(p.x - a.x) + @abs(p.y - a.y));
        const bonus: i32 = if (a.kind == 19) 2000 else if (a.state == .flipped) 1200 else 0;
        if (distance - bonus < best) {
            best = distance - bonus;
            tx = a.x;
            ty = a.y;
        }
    }

    if (ty < p.y - 16 * 16 and p.y >= 208 * 16) tx = 128 * 16;
    const dx = tx - p.x;
    return .{
        .left = dx < -5 * 16,
        .right = dx > 5 * 16,
        .run = true,
        .jump = (ty < p.y or g.tick % 150 < 50) and g.tick % 60 < 40,
    };
}

test "computer wins a match against a simple chaser without dropping a round" {
    var g: Game = .{ .bot = true };
    var bot: Bot = .{};
    g.start();
    for (0..60 * 60 * 10) |_| {
        g.update(.{ chase(&g, 0), bot.update(&g) });
        g.sound_count = 0;
        if (g.phase == .round_end and g.timer == 0) g.activate();
        if (g.phase == .match_end) break;
    }
    try std.testing.expectEqual([2]u8{ 0, 5 }, g.wins);
}
