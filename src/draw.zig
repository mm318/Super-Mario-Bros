//! A 256x224 software framebuffer, matching the SNES battle viewport.
const std = @import("std");
const sim = @import("game.zig");
const art = @import("assets.zig");
pub const width = 256;
pub const height = 224;
pub const Frame = struct {
    pixels: [width * height]u32 = undefined,
    pub fn rect(f: *Frame, x: i32, y: i32, w: i32, h: i32, col: u32) void {
        const x0 = @max(0, x);
        const y0 = @max(0, y);
        const x1 = @min(width, x + w);
        const y1 = @min(height, y + h);
        if (x1 <= x0 or y1 <= y0) return;
        var yy = y0;
        while (yy < y1) : (yy += 1) {
            var xx = x0;
            while (xx < x1) : (xx += 1) f.pixels[@intCast(yy * width + xx)] = col;
        }
    }
    pub fn blit(f: *Frame, id: usize, x: i32, y: i32, flipx: bool, flipy: bool) void {
        const img = art.image(id);
        for (0..img.h) |yy| for (0..img.w) |xx| {
            const dx = x + @as(i32, @intCast(xx));
            const dy = y + @as(i32, @intCast(yy));
            if (dx < 0 or dx >= width or dy < 0 or dy >= height) continue;
            const sx = if (flipx) img.w - 1 - xx else xx;
            const sy = if (flipy) (if (yy < 32) 31 - yy else yy) else yy;
            const p = img.rgba[(sy * img.w + sx) * 4 ..][0..4];
            if (p[3] == 0) continue;
            f.pixels[@intCast(dy * width + dx)] = 0xff000000 | (@as(u32, p[0]) << 16) | (@as(u32, p[1]) << 8) | p[2];
        };
    }
    pub fn text(f: *Frame, x: i32, y: i32, s: []const u8, col: u32, scale: i32) void {
        var cx = x;
        for (s) |ch| {
            if (ch == '\n') {
                cx = x;
                continue;
            }
            const bits = glyph(ch);
            for (0..7) |yy| for (0..5) |xx| {
                if (bits[yy] & (@as(u8, 16) >> @as(u3, @intCast(xx))) != 0) f.rect(cx + @as(i32, @intCast(xx)) * scale, y + @as(i32, @intCast(yy)) * scale, scale, scale, col);
            };
            cx += 6 * scale;
        }
    }
    fn center(f: *Frame, y: i32, s: []const u8, col: u32, scale: i32) void {
        f.text(@divTrunc(256 - @as(i32, @intCast(s.len)) * 6 * scale, 2), y, s, col, scale);
    }
    fn shade(f: *Frame) void {
        for (&f.pixels) |*p| p.* = 0xff000000 | ((p.* >> 1) & 0x007f7f7f);
    }
    fn panel(f: *Frame, x: i32, y: i32, w: i32, h: i32) void {
        f.rect(x - 2, y - 2, w + 4, h + 4, 0xfff8d878);
        f.rect(x, y, w, h, 0xff182828);
    }
    fn backgroundPatch(f: *Frame, id: usize, x: i32, y: i32, w: i32, h: i32) void {
        const im = art.image(id);
        var yy = @max(0, y);
        while (yy < @min(height, y + h)) : (yy += 1) {
            var xx = @max(0, x);
            while (xx < @min(width, x + w)) : (xx += 1) {
                const p = im.rgba[@as(usize, @intCast(yy * 256 + xx)) * 4 ..][0..4];
                f.rect(xx, yy, 1, 1, 0xff000000 | (@as(u32, p[0]) << 16) | (@as(u32, p[1]) << 8) | p[2]);
            }
        }
    }
    fn actor(f: *Frame, g: *const sim.Game, a: sim.Actor, slot: usize) void {
        const kind: usize = @min(a.kind, 19);
        const fr: usize = @intCast((a.anim >> @as(u5, if (a.kind == 3 or a.kind == 19) 2 else 3)) & 3);
        const x = @divFloor(a.x, 16) - 8 + (if (a.state == .flipped and a.timer < 192 and (g.tick / 4) % 2 == 0) @as(i32, 1) else 0);
        const y = @divFloor(a.y, 16) - 40;
        // Capture includes the separate Koopa head entries above the body.
        const orientation: usize = @intFromBool(a.shell_upright);
        const shell_frame: usize = (g.play_tick >> 2) & 3;
        const id: usize = if (a.pickup_timer > 0) art.layout.pickup[slot % 12] else if (a.turning) art.layout.turn[if (a.kind == 2) @as(usize, 1) else if (a.kind == 10) @as(usize, 2) else 0][@min(a.turn_phase, 5)] else if (a.state == .shell) (if (a.shell_upright) art.layout.shell_upright[shell_frame] else art.layout.shell_frames[shell_frame]) else if (a.kind == 10 and (a.state == .flipped or a.state == .dead)) art.layout.koopa_rest[orientation] else if (a.state == .flipped or a.state == .dead) switch (a.kind) {
            0 => art.layout.flipped_frames[0][fr],
            2 => art.layout.flipped_frames[1][fr],
            3 => art.layout.flipped_frames[2][fr],
            else => art.layout.actor_frames[kind][fr],
        } else if (a.kind == 2 and a.hits > 0) art.layout.angry_crab[fr] else if (a.kind == 0 and a.speed > 6) art.layout.fast_spiny[fr] else art.layout.actor_frames[kind][fr];
        const flip = a.facing_left and a.kind != 2;
        const py = y - @as(i32, if (a.pipe_timer > 0) 3 else 0);
        f.blit(id, x, py, flip, false);
        if (x < 0) f.blit(id, x + 256, py, flip, false);
        if (x + 32 > 256) f.blit(id, x - 256, py, flip, false);
    }
    fn arena(f: *Frame, g: *const sim.Game, variant: usize, hud: bool) void {
        f.blit(art.layout.arenas[variant], 0, 0, false, false);
        if (!hud) return;
        for (g.players, 0..) |p, i| for (0..@min(p.coins, 5)) |n| {
            const x = (if (i == 0) @as(i32, 72) else 160) + @as(i32, @intCast(n)) * 8;
            f.backgroundPatch(art.layout.backdrops[variant], x, 15, 8, 8);
            f.blit(art.layout.hud_coin[i], x, 15, false, false);
        };
        if ((g.phase == .round_end or g.phase == .match_end) and g.players[g.winner].coins >= 5) {
            const x: i32 = if (g.winner == 0) 52 else 140;
            f.backgroundPatch(art.layout.backdrops[variant], x, 12, 64, 16);
            f.blit(art.layout.hud_wave[g.winner][(g.victory_tick / 4) % 12], x, 12, false, false);
        }
    }
    fn results(f: *Frame, g: *const sim.Game, name_phase: usize) void {
        @import("results.zig").paint(&f.pixels, g, name_phase == 4);
    }
    fn resultPanels(f: *Frame, g: *const sim.Game, step: u8, name_phase: usize) void {
        var result: Frame = .{};
        result.results(g, name_phase);
        // Mode 2 offset-per-tile scrolling ($25:F9C2): the outer columns
        // sample the two halves of BG1's results page. The first column is
        // covered by the original 28 black 8x8 OAM entries.
        const edge: usize = @as(usize, step) * 8;
        for (0..height) |y| for (8..width) |x| {
            const sx: usize = if (x < edge) x + 128 - edge else if (x >= 256 - edge) x - 128 + edge else continue;
            f.pixels[y * width + x] = result.pixels[y * width + sx];
        };
        f.rect(0, 0, 8, 224, 0xff000000);
    }
    pub fn render(f: *Frame, g: *const sim.Game) void {
        const arena_id = art.layout.arenas[(g.round - 1) % 4];
        const ended = g.phase == .round_end or g.phase == .match_end;
        if (ended and g.timer <= 16) {
            if (g.result_exit > 0) {
                const next_variant = if (g.phase == .match_end) @as(usize, 0) else g.round % 4;
                f.arena(g, next_variant, false);
                f.resultPanels(g, g.result_exit - 1, 0);
            } else if (g.timer > 0) {
                f.arena(g, (g.round - 1) % 4, true);
                f.resultPanels(g, @intCast(17 - g.timer), 4);
                if (g.timer == 16) f.rect(8, 0, 240, 3, 0xff000000);
            } else f.results(g, (g.tick >> 2) & 3);
            return;
        }
        f.arena(g, (g.round - 1) % 4, true);
        // Erase the complete displaced tile, revealing the arena's BG2 layer.
        for (g.bumps) |b| if (b.timer > 0) {
            f.backgroundPatch(art.layout.backdrops[(g.round - 1) % 4], b.x, b.y - 1, 16, 16);
            f.blit(art.layout.bump_block, b.x, b.y - b.lift(), false, false);
        };
        if (g.pow_uses < 3) f.blit(art.layout.pow[g.pow_uses], 120, 152, false, false);
        for (g.actors, 0..) |a, slot| if (a.active and a.pipe_timer > 0) f.actor(g, a, slot);
        // Low-priority pipe occupants remain behind the BG1 pipe tiles.
        for ([_]i32{ 0, 224 }) |px| {
            f.backgroundPatch(arena_id, px, 15, 32, 32);
            f.backgroundPatch(arena_id, px, 175, 32, 32);
        }
        for (g.actors, 0..) |a, slot| if (a.active and a.pipe_timer == 0) f.actor(g, a, slot);
        for (g.particles) |p| if (p.life > 0) {
            const id = art.layout.star[@min((20 - p.life) / 5, 3)];
            const x = @divFloor(p.x, 16) - 4;
            const y = @divFloor(p.y, 16) - 8;
            f.blit(id, x, y, false, false);
            if (x < 0) f.blit(id, x + 256, y, false, false);
            if (x + 32 > 256) f.blit(id, x - 256, y, false, false);
        };
        for (g.dust) |d| if (d.life > 0) {
            const id = art.layout.dust[@min((20 - d.life) / 5, 3)];
            const x = @divFloor(d.x, 16);
            const y = @divFloor(d.y, 16);
            f.blit(id, x, y, false, false);
            if (x < 0) f.blit(id, x + 256, y, false, false);
            if (x + 8 > 256) f.blit(id, x - 256, y, false, false);
        };
        for (g.players, 0..) |p, i| {
            if (p.gone or (!p.dead and g.phase != .round_end and g.phase != .match_end and p.invincible > 0 and (g.tick / 4) % 2 == 0)) continue;
            const pose: usize = if (p.crouch) 5 else if (!p.ground) 4 else if (p.vx != 0) (if (p.big) ([_]usize{ 2, 1, 2, 3 })[(p.anim / 256) % 4] else ([_]usize{ 1, 2, 1, 2 })[(p.anim / 256) % 4]) else 0;
            const winning = (g.phase == .round_end or g.phase == .match_end) and g.winner == i and p.ground and p.vx == 0 and p.floor_stun == 0;
            const size: usize = @intFromBool(p.big);
            const id = if (p.dead) art.layout.death[i] else if (p.stun_pose) art.layout.stomped[i][size] else if (p.kick_timer > 0) art.layout.kick[i][size] else if (winning) art.layout.win[i][size] else if (p.skidding) art.layout.skid[i][size] else 1 + i * 12 + size * 6 + pose;
            const x = @divFloor(p.x, 16) - @as(i32, if (p.kick_timer > 0 and !p.dead and !p.stun_pose) 8 else 0);
            const y = @divFloor(p.y, 16) - 32;
            f.blit(id, x, y, p.facing_left and !p.dead and !winning, false);
            if (x < 0) f.blit(id, x + 256, y, p.facing_left and !p.dead and !winning, false);
        }
        switch (g.phase) {
            .title => {
                f.shade();
                f.panel(19, 36, 218, 154);
                f.center(49, "SUPER MARIO BROS. 3", 0xfff8d878, 1);
                f.center(65, "BATTLE GAME", 0xffffffff, 2);
                const items = [_][]const u8{ "2 PLAYERS", "1 PLAYER + CPU", "HOW TO PLAY" };
                for (items, 0..) |s, i| {
                    const y: i32 = 103 + @as(i32, @intCast(i)) * 19;
                    f.text(48, y, s, if (g.menu == i) 0xffffdb43 else 0xffb8c8b8, 1);
                    if (g.menu == i) f.text(34, y, ">", 0xffffdb43, 1);
                }
                f.center(169, "ENTER / START", 0xffb0e878, 1);
                f.center(204, "5 GAMES TO WIN", 0xffd0e0d0, 1);
            },
            .ready => {
                const id = if (g.round == 1 and g.timer > 136) art.layout.caption_five else art.layout.caption_round[@min(g.round - 1, 8)];
                f.blit(id, 0, 104, false, false);
            },
            .paused => {
                f.shade();
                f.panel(31, 66, 194, 91);
                f.center(78, "PAUSED", 0xffffdb43, 2);
                f.center(106, "ENTER / P TO RESUME", 0xffffffff, 1);
                f.center(123, "R RESTART MATCH", 0xffb8d0b8, 1);
                f.center(140, "ESC TITLE", 0xffb8d0b8, 1);
            },
            .round_end, .match_end => {
                f.blit(art.layout.victory_caption[g.winner][@min(g.victory_tick / 4, 3)], 0, 104, false, false);
            },
            .help => {
                f.shade();
                f.panel(7, 28, 242, 176);
                f.center(38, "HOW TO PLAY", 0xffffdb43, 2);
                const lines = [_][]const u8{ "BUMP FLOORS TO FLIP ENEMIES.", "TOUCH FLIPPED ENEMIES TO KICK.", "COLLECT COINS FROM THE PIPES.", "5 COINS WIN A ROUND.", "5 ROUNDS WIN THE MATCH.", "POW FLIPS ENEMIES: 3 USES.", "MUSHROOM GROWS. ? SWAPS YOU.", "DOWN: P1 G / P2 DOWN", "P1: F H / S JUMP / A RUN", "P2: LEFT RIGHT / , JUMP / M RUN", "GAMEPADS: D-PAD / A / X", "", "ENTER BACK" };
                for (lines, 0..) |s, i| f.text(16, 64 + @as(i32, @intCast(i)) * 10, s, 0xffd8e8d8, 1);
            },
            else => {},
        }
    }
};
fn glyph(raw: u8) [7]u8 {
    const ch = std.ascii.toUpper(raw);
    return switch (ch) {
        'A' => .{ 14, 17, 17, 31, 17, 17, 17 },
        'B' => .{ 30, 17, 17, 30, 17, 17, 30 },
        'C' => .{ 14, 17, 16, 16, 16, 17, 14 },
        'D' => .{ 30, 17, 17, 17, 17, 17, 30 },
        'E' => .{ 31, 16, 16, 30, 16, 16, 31 },
        'F' => .{ 31, 16, 16, 30, 16, 16, 16 },
        'G' => .{ 14, 17, 16, 23, 17, 17, 15 },
        'H' => .{ 17, 17, 17, 31, 17, 17, 17 },
        'I' => .{ 14, 4, 4, 4, 4, 4, 14 },
        'J' => .{ 7, 2, 2, 2, 18, 18, 12 },
        'K' => .{ 17, 18, 20, 24, 20, 18, 17 },
        'L' => .{ 16, 16, 16, 16, 16, 16, 31 },
        'M' => .{ 17, 27, 21, 21, 17, 17, 17 },
        'N' => .{ 17, 25, 21, 19, 17, 17, 17 },
        'O' => .{ 14, 17, 17, 17, 17, 17, 14 },
        'P' => .{ 30, 17, 17, 30, 16, 16, 16 },
        'Q' => .{ 14, 17, 17, 17, 21, 18, 13 },
        'R' => .{ 30, 17, 17, 30, 20, 18, 17 },
        'S' => .{ 15, 16, 16, 14, 1, 1, 30 },
        'T' => .{ 31, 4, 4, 4, 4, 4, 4 },
        'U' => .{ 17, 17, 17, 17, 17, 17, 14 },
        'V' => .{ 17, 17, 17, 17, 17, 10, 4 },
        'W' => .{ 17, 17, 17, 21, 21, 21, 10 },
        'X' => .{ 17, 17, 10, 4, 10, 17, 17 },
        'Y' => .{ 17, 17, 10, 4, 4, 4, 4 },
        'Z' => .{ 31, 1, 2, 4, 8, 16, 31 },
        '0' => .{ 14, 17, 19, 21, 25, 17, 14 },
        '1' => .{ 4, 12, 4, 4, 4, 4, 14 },
        '2' => .{ 14, 17, 1, 2, 4, 8, 31 },
        '3' => .{ 30, 1, 1, 14, 1, 1, 30 },
        '4' => .{ 2, 6, 10, 18, 31, 2, 2 },
        '5' => .{ 31, 16, 16, 30, 1, 1, 30 },
        '6' => .{ 14, 16, 16, 30, 17, 17, 14 },
        '7' => .{ 31, 1, 2, 4, 8, 8, 8 },
        '8' => .{ 14, 17, 17, 14, 17, 17, 14 },
        '9' => .{ 14, 17, 17, 15, 1, 1, 14 },
        '!' => .{ 4, 4, 4, 4, 4, 0, 4 },
        '?' => .{ 14, 17, 1, 2, 4, 0, 4 },
        '.' => .{ 0, 0, 0, 0, 0, 0, 4 },
        ':' => .{ 0, 4, 0, 0, 4, 0, 0 },
        '-' => .{ 0, 0, 0, 31, 0, 0, 0 },
        '+' => .{ 0, 4, 4, 31, 4, 4, 0 },
        '/' => .{ 1, 1, 2, 4, 8, 16, 16 },
        '>' => .{ 16, 8, 4, 2, 4, 8, 16 },
        else => @splat(0),
    };
}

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
    for (1..4) |i| try std.testing.expect(!std.mem.eql(u8, art.image(art.layout.arenas[i - 1]).rgba, art.image(art.layout.arenas[i]).rgba));
    for (art.layout.caption_round) |id| {
        var count: usize = 0;
        for (art.image(id).rgba, 0..) |value, i| if (i % 4 == 3 and value != 0) {
            count += 1;
        };
        try std.testing.expect(count > 50);
    }
    for (0..4) |i| {
        const m = art.music(i);
        try std.testing.expect(m.pcm.len > 1000 and m.loop_start <= m.pcm.len and m.loop_start % 4 == 0);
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
    try std.testing.expect(!std.mem.eql(u8, art.image(art.layout.shell_frames[0]).rgba, art.image(art.layout.shell_frames[1]).rgba));
    const fly = art.layout.actor_frames[3];
    try std.testing.expectEqualSlices(u8, art.image(fly[0]).rgba, art.image(fly[1]).rgba);
    try std.testing.expectEqualSlices(u8, art.image(fly[2]).rgba, art.image(fly[3]).rgba);
    try std.testing.expect(!std.mem.eql(u8, art.image(art.layout.hud_name_cycle[0][0]).rgba, art.image(art.layout.hud_name_cycle[0][1]).rgba));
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
        a.* = .{ .active = true, .kind = 10, .x = 8 * 16, .y = 48 * 16, .pipe_timer = 0, .state = .shell, .shell_upright = upright };
        var actual: Frame = .{};
        var expected: Frame = .{};
        actual.render(&g);
        expected.blit(art.layout.arenas[0], 0, 0, false, false);
        expected.blit(art.layout.pow[0], 120, 152, false, false);
        expected.blit(if (upright) art.layout.shell_upright[0] else art.layout.shell_frames[0], 0, 8, false, false);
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

test "all sixteen entering and sixteen exiting panel frames match original video pixels" {
    const reference = @import("fixtures/transition_reference.zig");
    var g: sim.Game = .{ .phase = .round_end, .round = 1, .wins = .{ 1, 0 } };
    var f: Frame = .{};
    for (reference.enter, 1..) |expected, step| {
        g.timer = @intCast(17 - step);
        f.render(&g);
        const actual = rgb5Fingerprint(&f, 0, 0, 256, 224);
        if (expected != actual) std.debug.print("Entry panel {d}\n", .{step});
        try std.testing.expectEqual(expected, actual);
    }
    g.timer = 0;
    g.result_exit_tick = 4;
    for (reference.exit, 0..) |expected, step| {
        g.result_exit = @intCast(step + 1);
        f.render(&g);
        const actual = rgb5Fingerprint(&f, 0, 0, 256, 224);
        if (expected != actual) std.debug.print("Exit panel {d}\n", .{step});
        try std.testing.expectEqual(expected, actual);
    }
}

test "result panels match 512 video frames for both winners and round and match endings" {
    var f: Frame = .{};
    for (@import("fixtures/result_cases.zig").cases) |case| {
        var g: sim.Game = .{ .phase = if (case.match) .match_end else .round_end, .round = case.round, .wins = case.wins, .winner = case.winner };
        for (case.enter, 1..) |expected, step| {
            g.timer = @intCast(17 - step);
            f.render(&g);
            const actual = rgb5Fingerprint(&f, 0, 0, 256, 224);
            if (actual != expected) std.debug.print("Round {d} winner {d} match {} entry {d}\n", .{ case.round, case.winner, case.match, step });
            try std.testing.expectEqual(expected, actual);
        }
        g.timer = 0;
        g.result_tick = case.age;
        g.result_palette_flip = case.flip;
        g.result_exit_tick = case.tick;
        for (case.exit, 0..) |expected, step| {
            g.result_exit = @intCast(step + 1);
            f.render(&g);
            const actual = rgb5Fingerprint(&f, 0, 0, 256, 224);
            if (actual != expected) std.debug.print("Round {d} winner {d} match {} exit {d}, tick {d}, age {d}, flip {}\n", .{ case.round, case.winner, case.match, step, case.tick, case.age, case.flip });
            try std.testing.expectEqual(expected, actual);
        }
    }
}

test "both complete match-results animation cycles agree with 256 original video frames" {
    var f: Frame = .{};
    for (@import("fixtures/result_animation.zig").traces) |trace| {
        const first = trace.frames[0];
        var g: sim.Game = .{ .phase = .match_end, .winner = trace.winner, .tick = first.tick, .result_tick = first.age, .result_palette_flip = first.flip };
        g.wins[trace.winner] = 5;
        for (trace.frames, 0..) |frame, step| {
            f.render(&g);
            const actual = rgb5Fingerprint(&f, 0, 0, 256, 224);
            if (actual != frame.pixels) std.debug.print("Match animation winner {d} frame {d}: tick{d} age{d} flip{}; observed tick{d} age{d} flip{}\n", .{ trace.winner, step, g.tick, g.result_tick, g.result_palette_flip, frame.tick, frame.age, frame.flip });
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
        try std.testing.expectEqual(reference.coins[variant][player], rgb5Fingerprint(&f, x, 12, 64, 16));
        g.phase = .round_end;
        g.timer = 208;
        g.winner = player;
        g.players[player].coins = 5;
        for (0..12) |phase| {
            g.victory_tick = @intCast(phase * 4);
            f.render(&g);
            try std.testing.expectEqual(reference.waves[variant][player][phase], rgb5Fingerprint(&f, x, 12, 64, 16));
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
        const expected = if (player == 0) [4]usize{ 41, 79, 86, 92 } else [4]usize{ 170, 79, 213, 92 };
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
        if (orientation == 1) try std.testing.expect(wy * gn > gy * wn) else try std.testing.expect(wy * gn < gy * wn);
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
        for (waves[1..]) |id| try std.testing.expect(!std.mem.eql(u8, art.image(waves[0]).rgba, art.image(id).rgba));
        const text = art.image(art.layout.victory_caption[player][3]);
        var alpha: usize = 0;
        for (text.rgba, 0..) |byte, n| if (n % 4 == 3 and byte > 0) {
            alpha += 1;
        };
        try std.testing.expect(alpha > 300);
        var changes = false;
        for (art.layout.turn[player]) |id| if (!std.mem.eql(u8, art.image(art.layout.turn[player][0]).rgba, art.image(id).rgba)) {
            changes = true;
        };
        try std.testing.expect(changes);
    }
}
