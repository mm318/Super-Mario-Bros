//! Software renderer, embedded assets, and frozen video observations.
const std = @import("std");
const battle = @import("battle");
const sim = battle.game;
const art = battle.assets;
const Frame = battle.draw.Frame;
const width = battle.draw.width;
const height = battle.draw.height;

test "render every screen with recovered assets" {
    var f: Frame = .{};
    var g: sim.Game = .{};
    inline for (std.meta.tags(sim.Phase)) |phase| {
        g.phase = phase;
        f.render(&g);
    }
}

test "render active and flipped object states and validate embedded PCM" {
    var f: Frame = .{};
    var g: sim.Game = .{};
    g.phase = .playing;
    for (0..20) |kind| {
        const a = g.addActor(@intCast(kind), false).?;
        a.x = @as(i32, @intCast(kind % 10)) * 24 * 16;
        a.y = (if (kind < 10) @as(i32, 80) else 144) * 16;
    }
    f.render(&g);

    for (&g.actors) |*a| if (a.active) {
        a.state = .flipped;
    };
    f.render(&g);

    const pcm = @embedFile("game_sounds");
    try std.testing.expectEqualStrings("SMB3SFX1", pcm[0..8]);
    for (0..std.meta.tags(sim.Sound).len) |i| {
        const d = 8 + i * 8;
        const off = std.mem.readInt(u32, pcm[d..][0..4], .little);
        const len = std.mem.readInt(u32, pcm[d + 4 ..][0..4], .little);
        try std.testing.expect(len > 1000 and len % 4 == 0 and off + len <= pcm.len);
    }
}

test "player OAM captures contain real steps and four round appearances differ" {
    for (0..2) |player| {
        const small_a = art.image(1 + player * 12 + 1);
        const small_b = art.image(1 + player * 12 + 2);
        try std.testing.expect(!std.mem.eql(u8, small_a.rgba, small_b.rgba));
        const big_a = art.image(1 + player * 12 + 6 + 1);
        const big_b = art.image(1 + player * 12 + 6 + 3);
        try std.testing.expect(!std.mem.eql(u8, big_a.rgba, big_b.rgba));
    }

    for (1..4) |i| {
        const previous = art.image(art.layout.arenas[i - 1]).rgba;
        try std.testing.expect(!std.mem.eql(u8, previous, art.image(art.layout.arenas[i]).rgba));
    }

    for (art.layout.caption_round) |id| {
        var count: usize = 0;
        for (art.image(id).rgba, 0..) |value, i| if (i % 4 == 3 and value != 0) {
            count += 1;
        };
        try std.testing.expect(count > 50);
    }

    for (0..4) |i| {
        const m = art.music(i);
        try std.testing.expect(m.pcm.len > 1000 and
            m.loop_start <= m.pcm.len and
            m.loop_start % 4 == 0);
    }
}

test "ground enemies fly coins and shells have distinct recovered frames" {
    for ([_]usize{ 0, 2, 3, 7, 10, 19 }) |kind| {
        const ids = art.layout.actor_frames[kind];
        var differs = false;
        for (ids[1..]) |id| if (!std.mem.eql(u8, art.image(ids[0]).rgba, art.image(id).rgba)) {
            differs = true;
        };
        try std.testing.expect(differs);
    }

    const shells = art.layout.shell_frames;
    try std.testing.expect(!std.mem.eql(u8, art.image(shells[0]).rgba, art.image(shells[1]).rgba));

    const fly = art.layout.actor_frames[3];
    try std.testing.expectEqualSlices(u8, art.image(fly[0]).rgba, art.image(fly[1]).rgba);
    try std.testing.expectEqualSlices(u8, art.image(fly[2]).rgba, art.image(fly[3]).rgba);

    const names = art.layout.hud_name_cycle[0];
    try std.testing.expect(!std.mem.eql(u8, art.image(names[0]).rgba, art.image(names[1]).rgba));

    const koopa = art.image(art.layout.actor_frames[10][0]);
    var head_pixels: usize = 0;
    for (koopa.rgba[0 .. 24 * 32 * 4], 0..) |value, i| if (i % 4 == 3 and value != 0) {
        head_pixels += 1;
    };
    try std.testing.expect(head_pixels > 20);

    for (art.layout.dust) |id| {
        var count: usize = 0;
        for (art.image(id).rgba, 0..) |value, i| if (i % 4 == 3 and value != 0) {
            count += 1;
        };
        try std.testing.expect(count > 0);
    }

    const block = art.image(art.layout.bump_block);
    for (block.rgba, 0..) |value, i| if (i % 4 == 3) {
        try std.testing.expectEqual(@as(u8, 255), value);
    };
}

test "players render in front of pipes while pipe occupants remain occluded" {
    var g: sim.Game = .{ .phase = .playing };
    var actual: Frame = .{};
    var expected: Frame = .{};
    g.players[0] = .{ .x = 8 * 16, .y = 48 * 16 };
    g.players[1].invincible = 10;
    const a = g.addActor(0, false).?;
    a.x = 8 * 16;
    a.y = 48 * 16;
    actual.render(&g);

    expected.blit(art.layout.arenas[0], 0, 0, false, false);
    expected.blit(art.layout.pow[0], 120, 152, false, false);
    expected.blit(7, 8, 16, false, false);
    try std.testing.expectEqualSlices(u32, &expected.pixels, &actual.pixels);
}

test "free shells of either orientation draw over upper pipes" {
    for ([_]bool{ false, true }) |upright| {
        var g: sim.Game = .{ .phase = .playing };
        g.players[0].gone = true;
        g.players[1].gone = true;
        const a = g.addActor(10, false).?;
        a.* = .{
            .active = true,
            .kind = 10,
            .x = 8 * 16,
            .y = 48 * 16,
            .pipe_timer = 0,
            .state = .shell,
            .shell_upright = upright,
        };

        var actual: Frame = .{};
        var expected: Frame = .{};
        actual.render(&g);

        const shell = if (upright) art.layout.shell_upright[0] else art.layout.shell_frames[0];
        expected.blit(art.layout.arenas[0], 0, 0, false, false);
        expected.blit(art.layout.pow[0], 120, 152, false, false);
        expected.blit(shell, 0, 8, false, false);
        try std.testing.expectEqualSlices(u32, &expected.pixels, &actual.pixels);
    }
}

fn rgb5Fingerprint(f: *const Frame, x0: usize, y0: usize, w: usize, h: usize) u64 {
    var hash: u64 = 14695981039346656037;
    for (y0..y0 + h) |y| for (x0..x0 + w) |x| {
        const p = f.pixels[y * width + x];
        for ([_]u5{ 16, 8, 0 }) |shift| {
            const value = (((p >> shift) & 255) * 31 + 127) / 255;
            hash = (hash ^ value) *% 1099511628211;
        }
    };
    return hash;
}

/// The cartridge hides the results screen's first 8 columns behind black
/// sprites; the port shows them, so blank them before comparing.
fn resultFingerprint(f: *const Frame) u64 {
    var masked = f.*;
    for (0..height) |y| @memset(masked.pixels[y * width ..][0..8], 0xff000000);
    return rgb5Fingerprint(&masked, 0, 0, width, height);
}

test "all sixteen entering and sixteen exiting panel frames match original video pixels" {
    const reference = @import("fixtures/transition_reference.zig");
    var g: sim.Game = .{ .phase = .round_end, .round = 1, .wins = .{ 1, 0 } };
    var f: Frame = .{};
    for (reference.enter, 1..) |expected, step| {
        g.timer = @intCast(17 - step);
        f.render(&g);
        const actual = resultFingerprint(&f);
        if (expected != actual) std.debug.print("Entry panel {d}\n", .{step});
        try std.testing.expectEqual(expected, actual);
    }

    g.timer = 0;
    g.result_exit_tick = 4;
    for (reference.exit, 0..) |expected, step| {
        g.result_exit = @intCast(step + 1);
        f.render(&g);
        const actual = resultFingerprint(&f);
        if (expected != actual) std.debug.print("Exit panel {d}\n", .{step});
        try std.testing.expectEqual(expected, actual);
    }
}

test "result panels match 512 video frames for both winners and round and match endings" {
    var f: Frame = .{};
    for (@import("fixtures/result_cases.zig").cases) |case| {
        var g: sim.Game = .{
            .phase = if (case.match) .match_end else .round_end,
            .round = case.round,
            .wins = case.wins,
            .winner = case.winner,
        };
        for (case.enter, 1..) |expected, step| {
            g.timer = @intCast(17 - step);
            f.render(&g);
            const actual = resultFingerprint(&f);
            if (actual != expected) std.debug.print(
                "Round {d} winner {d} match {} entry {d}\n",
                .{ case.round, case.winner, case.match, step },
            );
            try std.testing.expectEqual(expected, actual);
        }

        g.timer = 0;
        g.result_tick = case.age;
        g.result_palette_flip = case.flip;
        g.result_exit_tick = case.tick;
        for (case.exit, 0..) |expected, step| {
            g.result_exit = @intCast(step + 1);
            f.render(&g);
            const actual = resultFingerprint(&f);
            if (actual != expected) std.debug.print(
                "Round {d} winner {d} match {} exit {d}, tick {d}, age {d}, flip {}\n",
                .{ case.round, case.winner, case.match, step, case.tick, case.age, case.flip },
            );
            try std.testing.expectEqual(expected, actual);
        }
    }
}

test "both complete match-results animation cycles agree with 256 original video frames" {
    var f: Frame = .{};
    for (@import("fixtures/result_animation.zig").traces) |trace| {
        const first = trace.frames[0];
        var g: sim.Game = .{
            .phase = .match_end,
            .winner = trace.winner,
            .tick = first.tick,
            .result_tick = first.age,
            .result_palette_flip = first.flip,
        };
        g.wins[trace.winner] = 5;

        for (trace.frames, 0..) |frame, step| {
            f.render(&g);
            const actual = resultFingerprint(&f);
            if (actual != frame.pixels) std.debug.print(
                "Match animation winner {d} frame {d}: tick{d} age{d} flip{}; observed tick{d} age{d} flip{}\n",
                .{
                    trace.winner,
                    step,
                    g.tick,
                    g.result_tick,
                    g.result_palette_flip,
                    frame.tick,
                    frame.age,
                    frame.flip,
                },
            );
            try std.testing.expectEqual(frame.pixels, actual);
            g.update(.{ .{}, .{} });
        }
    }
}

test "collected coins and all twelve winning HUD phases match video in every arena" {
    const reference = @import("fixtures/hud_reference.zig");
    var f: Frame = .{};
    for (0..4) |variant| for (0..2) |player| {
        var g: sim.Game = .{ .phase = .playing, .round = @intCast(variant + 1) };
        g.players[player].coins = 1;
        f.render(&g);

        const x: usize = if (player == 0) 52 else 140;
        try std.testing.expectEqual(
            reference.coins[variant][player],
            rgb5Fingerprint(&f, x, 12, 64, 16),
        );

        g.phase = .round_end;
        g.timer = 208;
        g.winner = player;
        g.players[player].coins = 5;
        for (0..12) |phase| {
            g.victory_tick = @intCast(phase * 4);
            f.render(&g);
            try std.testing.expectEqual(
                reference.waves[variant][player][phase],
                rgb5Fingerprint(&f, x, 12, 64, 16),
            );
        }
    };
}

test "results use the recovered numeral tiles and winner name cycles" {
    var g: sim.Game = .{ .phase = .round_end, .timer = 0, .round = 9, .wins = .{ 5, 4 } };
    var f: Frame = .{};
    var phase0: Frame = .{};
    phase0.render(&g);
    g.tick = 4;
    f.render(&g);

    var flashing = false;
    for (80..96) |y| for (40..80) |x| {
        if (phase0.pixels[y * 256 + x] != f.pixels[y * 256 + x]) flashing = true;
    };
    try std.testing.expect(flashing);

    const digit = art.image(art.layout.digits[5]);
    for (0..16) |y| for (0..16) |x| {
        const p = digit.rgba[(y * 16 + x) * 4 ..][0..4];
        const color = 0xff000000 | @as(u32, p[0]) << 16 | @as(u32, p[1]) << 8 | p[2];
        try std.testing.expectEqual(color, f.pixels[(127 + y) * 256 + 104 + x]);
    };
}

test "every flashing name pixel lies at its measured original screen position" {
    for (0..2) |player| {
        var g: sim.Game = .{ .phase = .round_end, .winner = player, .timer = 0 };
        var a: Frame = .{};
        var b: Frame = .{};
        a.render(&g);
        g.tick = 8;
        b.render(&g);

        var box = [4]usize{ 256, 224, 0, 0 };
        var count: usize = 0;
        for (0..224) |y| for (0..256) |x| {
            if (a.pixels[y * 256 + x] == b.pixels[y * 256 + x]) continue;
            count += 1;
            box[0] = @min(box[0], x);
            box[1] = @min(box[1], y);
            box[2] = @max(box[2], x);
            box[3] = @max(box[3], y);
        };

        const expected = if (player == 0)
            [4]usize{ 41, 79, 86, 92 }
        else
            [4]usize{ 170, 79, 213, 92 };
        try std.testing.expectEqual(expected, box);
        try std.testing.expectEqual(@as(usize, if (player == 0) 452 else 353), count);
    }
}

test "upright shells place the white lip below the green dome" {
    for (art.layout.koopa_rest, 0..) |id, orientation| {
        const img = art.image(id);
        var wy: usize = 0;
        var wn: usize = 0;
        var gy: usize = 0;
        var gn: usize = 0;
        for (0..img.h) |y| for (0..img.w) |x| {
            const p = img.rgba[(y * img.w + x) * 4 ..][0..4];
            if (p[3] == 0) continue;
            if (p[0] > 180 and p[1] > 180 and p[2] > 180) {
                wy += y;
                wn += 1;
            } else if (p[1] > p[0] and p[1] > p[2]) {
                gy += y;
                gn += 1;
            }
        };

        try std.testing.expect(wn > 0 and gn > 0);
        if (orientation == 1)
            try std.testing.expect(wy * gn > gy * wn)
        else
            try std.testing.expect(wy * gn < gy * wn);
    }
}

test "original contact effects captions and scoreboard waves have real changing pixels" {
    for (art.layout.star) |id| {
        var alpha: usize = 0;
        for (art.image(id).rgba, 0..) |byte, n| if (n % 4 == 3 and byte > 0) {
            alpha += 1;
        };
        try std.testing.expect(alpha > 10);
    }

    for (0..2) |player| {
        const waves = art.layout.hud_wave[player];
        const first_wave = art.image(waves[0]).rgba;
        for (waves[1..]) |id| {
            try std.testing.expect(!std.mem.eql(u8, first_wave, art.image(id).rgba));
        }

        const text = art.image(art.layout.victory_caption[player][3]);
        var alpha: usize = 0;
        for (text.rgba, 0..) |byte, n| if (n % 4 == 3 and byte > 0) {
            alpha += 1;
        };
        try std.testing.expect(alpha > 300);

        const first_turn = art.image(art.layout.turn[player][0]).rgba;
        var changes = false;
        for (art.layout.turn[player]) |id| if (!std.mem.eql(u8, first_turn, art.image(id).rgba)) {
            changes = true;
        };
        try std.testing.expect(changes);
    }
}
