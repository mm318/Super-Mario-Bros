//! Results BG1 tile rendering and animation, derived from $25:F1E1/F670.
const std = @import("std");
const sim = @import("game.zig");
const data = @embedFile("game_results");
const maps = 8 + 32768;
const palettes = maps + 8192;
const heads = palettes + 256;
const digits = heads + 480;
const name_colors = digits + 80;
const star_colors = name_colors + 32;
fn word(off: usize) u16 {
    return std.mem.readInt(u16, data[off..][0..2], .little);
}
pub fn paint(pixels: *[256 * 224]u32, g: *const sim.Game, initial: bool) void {
    const match = g.phase == .match_end;
    const page = g.winner + @as(usize, if (match) 2 else 0);
    var map: [1024]u16 = undefined;
    var palette: [128]u16 = undefined;
    for (&map, 0..) |*v, i| v.* = word(maps + page * 2048 + i * 2);
    for (&palette, 0..) |*v, i| v.* = word(palettes + i * 2);
    const frozen = g.result_exit > 0;
    const tick = if (frozen) g.result_exit_tick else g.tick;
    if (!initial) {
        for (0..2) |player| {
            var pose: usize = if (player == g.winner) 0 else 4;
            if (match) {
                const age = g.result_tick & 127;
                pose = (if (player == g.winner) @as(usize, 2) else 4) + @as(usize, @intFromBool(if (player == g.winner) (age >= 16 and age < 32) or (age >= 52 and age < 84) else tick & 0x28 == 0));
            }
            for (0..4) |y| {
                for (0..5) |x| map[(15 + y) * 32 + 5 + player * 17 + x] = word(heads + (player * 6 + pose) * 40 + (y * 5 + x) * 2);
            }
        }
        if (match) {
            palette[57] = word(star_colors + @as(usize, (tick >> 2) & 3) * 2);
            if (g.result_palette_flip) {
                for ([_][2]usize{ .{ 51, 55 }, .{ 53, 52 }, .{ 54, 56 } }) |pair| std.mem.swap(u16, &palette[pair[0]], &palette[pair[1]]);
            }
        } else {
            const base: usize = if (g.winner == 0) 74 else 90;
            const off = name_colors + (if (g.winner == 0) @as(usize, 0) else 8) + ((tick >> 2) & 3) * 2;
            palette[base] = word(off);
            palette[base + 1] = word(off + 16);
        }
    }
    for (0..2) |player| {
        const count = @min(@max(g.match_wins[player], @as(u8, if (match and player == g.winner) 1 else 0)), 6);
        for (0..6) |n| {
            const visible = n < count and (initial or !match or player != g.winner or n + 1 != count or tick & 0x30 != 0);
            map[13 * 32 + 5 + player * 16 + n] = if (visible) 0x0c0d else 0x0c81;
        }
    }
    for ([_]usize{ 13, 17, 19 }, [_]usize{ 16, 16, 4 }, [_]usize{ g.wins[0], g.wins[1], @min(g.round, 9) }) |x, y, number| {
        for (0..2) |yy| {
            for (0..2) |xx| map[(y + yy) * 32 + x + xx] = word(digits + @as(usize, @min(number, 9)) * 8 + (yy * 2 + xx) * 2);
        }
    }
    map[22 * 32 + 7] = if (g.result_quit) 0x0c81 else 0x0c5b;
    map[22 * 32 + 19] = if (g.result_quit) 0x0c5b else 0x0c81;
    for (0..224) |y| for (0..256) |x| {
        const yy = y + 1;
        const t = map[(yy / 8) * 32 + x / 8];
        const tx: u3 = @intCast(if (t & 0x4000 != 0) x % 8 else 7 - x % 8);
        const ty = if (t & 0x8000 != 0) 7 - yy % 8 else yy % 8;
        var n: u8 = 0;
        for (0..4) |plane| {
            const off = 8 + @as(usize, t & 1023) * 32 + ty * 2 + (plane & 1) + (plane / 2) * 16;
            n |= ((data[off] >> tx) & 1) << @as(u3, @intCast(plane));
        }
        const color = palette[if (n == 0) 0 else @as(usize, (t >> 10) & 7) * 16 + n];
        pixels[y * 256 + x] = if (x < 8) 0xff000000 else 0xff000000 | @as(u32, color & 31) * 255 / 31 << 16 | @as(u32, (color >> 5) & 31) * 255 / 31 << 8 | @as(u32, (color >> 10) & 31) * 255 / 31;
    };
}
