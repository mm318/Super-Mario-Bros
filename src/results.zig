//! Results BG1 tile rendering and animation, derived from $25:F1E1/F670.
const std = @import("std");

const sim = @import("game.zig");

const data = @embedFile("game_results");

// Section offsets from the SMB3RES2 header (see assets/README.md).
const tiles = offset(16);
const map_rows = offset(20);
const pages = offset(24);
const palettes = offset(28);
const heads = offset(32);
const digits = offset(36);
const name_colors = offset(40);
const star_colors = offset(44);
const dynamic = offset(48);

// Tilemap words inserted at runtime, with tile ids remapped into the compact pool.
const medal = word(dynamic);
const blank = word(dynamic + 2);
const arrow = word(dynamic + 4);

fn offset(header: usize) usize {
    return std.mem.readInt(u32, data[header..][0..4], .little);
}

fn word(off: usize) u16 {
    return std.mem.readInt(u16, data[off..][0..2], .little);
}

pub fn paint(pixels: *[256 * 224]u32, g: *const sim.Game, initial: bool) void {
    const match = g.phase == .match_end;
    const page = g.winner + @as(usize, if (match) 2 else 0);
    var map: [1024]u16 = undefined;
    var palette: [128]u16 = undefined;
    for (0..32) |y| {
        const row: usize = word(pages + (page * 32 + y) * 2);
        for (0..32) |x| map[y * 32 + x] = word(map_rows + row * 64 + x * 2);
    }
    for (&palette, 0..) |*v, i| v.* = word(palettes + i * 2);

    const frozen = g.result_exit > 0;
    const tick = if (frozen) g.result_exit_tick else g.tick;
    if (!initial) {
        for (0..2) |player| {
            var pose: usize = if (player == g.winner) 0 else 4;
            if (match) {
                const age = g.result_tick & 127;
                const alt = if (player == g.winner)
                    (age >= 16 and age < 32) or (age >= 52 and age < 84)
                else
                    tick & 0x28 == 0;
                const base: usize = if (player == g.winner) 2 else 4;
                pose = base + @as(usize, @intFromBool(alt));
            }
            for (0..4) |y| {
                for (0..5) |x| {
                    const tile = heads + (player * 6 + pose) * 40 + (y * 5 + x) * 2;
                    map[(15 + y) * 32 + 5 + player * 17 + x] = word(tile);
                }
            }
        }

        if (match) {
            palette[57] = word(star_colors + @as(usize, (tick >> 2) & 3) * 2);
            if (g.result_palette_flip) {
                for ([_][2]usize{ .{ 51, 55 }, .{ 53, 52 }, .{ 54, 56 } }) |pair| {
                    std.mem.swap(u16, &palette[pair[0]], &palette[pair[1]]);
                }
            }
        } else {
            const base: usize = if (g.winner == 0) 74 else 90;
            const player_colors = name_colors + (if (g.winner == 0) @as(usize, 0) else 8);
            const off = player_colors + ((tick >> 2) & 3) * 2;
            palette[base] = word(off);
            palette[base + 1] = word(off + 16);
        }
    }

    for (0..2) |player| {
        const earned = @as(u8, if (match and player == g.winner) 1 else 0);
        const count = @min(@max(g.match_wins[player], earned), 6);
        for (0..6) |n| {
            const blinking = match and player == g.winner and n + 1 == count;
            const visible = n < count and (initial or !blinking or tick & 0x30 != 0);
            map[13 * 32 + 5 + player * 16 + n] = if (visible) medal else blank;
        }
    }

    const columns = [_]usize{ 13, 17, 19 };
    const rows = [_]usize{ 16, 16, 4 };
    const numbers = [_]usize{ g.wins[0], g.wins[1], @min(g.round, 9) };
    for (columns, rows, numbers) |x, y, number| {
        for (0..2) |yy| {
            for (0..2) |xx| {
                const tile = digits + @as(usize, @min(number, 9)) * 8 + (yy * 2 + xx) * 2;
                map[(y + yy) * 32 + x + xx] = word(tile);
            }
        }
    }
    map[22 * 32 + 7] = if (g.result_quit) blank else arrow;
    map[22 * 32 + 19] = if (g.result_quit) arrow else blank;

    for (0..224) |y| for (0..256) |x| {
        const yy = y + 1;
        const t = map[(yy / 8) * 32 + x / 8];
        const tx: u3 = @intCast(if (t & 0x4000 != 0) x % 8 else 7 - x % 8);
        const ty = if (t & 0x8000 != 0) 7 - yy % 8 else yy % 8;
        var n: u8 = 0;
        for (0..4) |plane| {
            const off = tiles + @as(usize, t & 1023) * 32 + ty * 2 + (plane & 1) + (plane / 2) * 16;
            n |= ((data[off] >> tx) & 1) << @as(u3, @intCast(plane));
        }
        const color = palette[if (n == 0) 0 else @as(usize, (t >> 10) & 7) * 16 + n];
        const r = @as(u32, color & 31) * 255 / 31;
        const gr = @as(u32, (color >> 5) & 31) * 255 / 31;
        const b = @as(u32, (color >> 10) & 31) * 255 / 31;
        pixels[y * 256 + x] = 0xff000000 | r << 16 | gr << 8 | b;
    };
}
