//! Original 8x8 font faces. Missing characters return null; palettes belong to callers.
const std = @import("std");

pub const data = @embedFile("game_fonts");

pub const Face = enum(u8) { dialogue, letter, display };

pub const width = 8;
pub const height = 8;
pub const advance = 8;
pub const line_height = 10;

pub const Glyph = struct {
    id: u16,

    /// 0 transparent, 1 foreground, 2 accent, 3 outline.
    pub fn pixel(g: Glyph, x: usize, y: usize) u2 {
        std.debug.assert(x < width and y < height);
        const packed_pixel = data[word(24) + @as(usize, g.id) * 16 + y * 2 + x / 4];
        return @truncate(packed_pixel >> @as(u3, @intCast(6 - (x % 4) * 2)));
    }
};

pub fn word(off: usize) u32 {
    return std.mem.readInt(u32, data[off..][0..4], .little);
}

pub fn glyph(face: Face, ch: u8) ?Glyph {
    if (ch >= 128) return null;
    const off = word(20) + (@as(usize, @backingInt(face)) * 128 + ch) * 2;
    const id = std.mem.readInt(u16, data[off..][0..2], .little);
    return if (id == 0xffff) null else .{ .id = id };
}
