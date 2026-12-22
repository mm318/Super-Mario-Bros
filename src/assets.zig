const std = @import("std");

pub const layout = @import("game_layout");
pub const data = @embedFile("game_assets");

pub const Image = struct { w: usize, h: usize, rgba: []const u8 };

pub fn word(off: usize) u32 {
    return std.mem.readInt(u32, data[off..][0..4], .little);
}

pub fn image(id: usize) Image {
    const d = 16 + id * 12;
    const off = word(d);
    const w = word(d + 4);
    const h = word(d + 8);
    return .{ .w = w, .h = h, .rgba = data[off..][0 .. w * h * 4] };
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
