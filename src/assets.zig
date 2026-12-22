const std = @import("std");

pub const layout = @import("game_layout");
pub const data = @embedFile("game_assets");
pub const fonts = @import("fonts.zig");

/// An image is a row-major map of u16 ids into the shared 8x8 RGBA tile pool.
pub const Image = struct {
    w: usize,
    h: usize,
    tilemap: []const u8,

    pub fn pixel(im: Image, x: usize, y: usize) *const [4]u8 {
        std.debug.assert(x < im.w and y < im.h);
        const entry = ((y / 8) * ((im.w + 7) / 8) + x / 8) * 2;
        const tile = std.mem.readInt(u16, im.tilemap[entry..][0..2], .little);
        const off = word(24) + @as(usize, tile) * 256 + ((y % 8) * 8 + x % 8) * 4;
        return data[off..][0..4];
    }

    pub fn eql(a: Image, b: Image) bool {
        return a.w == b.w and a.h == b.h and std.mem.eql(u8, a.tilemap, b.tilemap);
    }
};

pub fn word(off: usize) u32 {
    return std.mem.readInt(u32, data[off..][0..4], .little);
}

pub fn image(id: usize) Image {
    std.debug.assert(id < word(8));
    const d = word(16) + id * 12;
    const off = word(d);
    const w = word(d + 4);
    const h = word(d + 8);
    const tiles = ((w + 7) / 8) * ((h + 7) / 8);
    return .{ .w = w, .h = h, .tilemap = data[off..][0 .. tiles * 2] };
}

pub const Music = struct { pcm: []const u8, loop_start: usize };

pub fn music(track: usize) Music {
    const bytes = @embedFile("game_music");
    const d = 8 + track * 12;
    const off = std.mem.readInt(u32, bytes[d..][0..4], .little);
    const len = std.mem.readInt(u32, bytes[d + 4 ..][0..4], .little);
    const start = std.mem.readInt(u32, bytes[d + 8 ..][0..4], .little);
    return .{ .pcm = bytes[off..][0..len], .loop_start = start };
}
