//! Embedded image and font containers: headers, bounds, and verified coverage.
const std = @import("std");
const battle = @import("battle");
const art = battle.assets;
const fonts = battle.fonts;

const upper = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
const lower = "abcdefghijklmnopqrstuvwxyz";
const numerals = "0123456789";

test "image directory and canonical tile maps stay within their sections" {
    try std.testing.expectEqualStrings("SMB3BAT2", art.data[0..8]);
    try std.testing.expectEqual(art.data.len, art.word(28));
    try std.testing.expectEqual(art.word(24) + art.word(12) * 256, art.data.len);

    for (0..art.word(8)) |id| {
        const d = art.word(16) + id * 12;
        const im = art.image(id);
        try std.testing.expect(im.w > 0 and im.h > 0);
        try std.testing.expect(art.word(d) >= art.word(20));
        try std.testing.expect(art.word(d) + im.tilemap.len <= art.word(24));

        var off: usize = 0;
        while (off < im.tilemap.len) : (off += 2) {
            const tile = std.mem.readInt(u16, im.tilemap[off..][0..2], .little);
            try std.testing.expect(tile < art.word(12));
        }
    }
}

test "font maps preserve original coverage and shared glyphs" {
    try std.testing.expectEqualStrings("SMB3FNT1", fonts.data[0..8]);
    try std.testing.expectEqual(@as(u32, 3), fonts.word(8));
    try std.testing.expectEqual(fonts.data.len, fonts.word(28));
    try std.testing.expectEqual(fonts.data.len, fonts.word(24) + fonts.word(12) * 16);

    for (std.meta.tags(fonts.Face)) |face| {
        for (0..128) |ch| if (fonts.glyph(face, @intCast(ch))) |g| {
            try std.testing.expect(g.id < fonts.word(12));
        };
        try std.testing.expectEqual(@as(u16, 0), fonts.glyph(face, ' ').?.id);
    }

    for (upper ++ lower ++ numerals) |ch| {
        try std.testing.expect(fonts.glyph(.dialogue, ch) != null);
    }
    for ([_]fonts.Face{ .dialogue, .letter }) |face| {
        for ("!?'. ,") |ch| {
            const g = fonts.glyph(face, ch).?;
            try std.testing.expect((g.id == 0) == (ch == ' '));
        }
    }
    for (upper ++ lower) |ch| try std.testing.expect(fonts.glyph(.letter, ch) != null);
    for (upper) |ch| try std.testing.expect(fonts.glyph(.display, ch) != null);
    for (lower ++ numerals) |ch| try std.testing.expect(fonts.glyph(.display, ch) == null);
    for (numerals) |ch| try std.testing.expect(fonts.glyph(.letter, ch) == null);
    try std.testing.expect(fonts.glyph(.dialogue, 128) == null);

    var shared: usize = 0;
    for (upper ++ lower) |ch| {
        if (fonts.glyph(.dialogue, ch).?.id == fonts.glyph(.letter, ch).?.id) shared += 1;
    }
    try std.testing.expectEqual(@as(usize, 50), shared);

    for ("ah", [_]usize{ 2, 10 }) |ch, expected| {
        const dialogue = fonts.glyph(.dialogue, ch).?;
        const letter = fonts.glyph(.letter, ch).?;
        var changed: usize = 0;
        for (0..8) |y| for (0..8) |x| {
            if (dialogue.pixel(x, y) != letter.pixel(x, y)) changed += 1;
        };
        try std.testing.expectEqual(expected, changed);
    }

    var seen: [4]bool = @splat(false);
    for (upper) |ch| for (0..8) |y| for (0..8) |x| {
        seen[fonts.glyph(.display, ch).?.pixel(x, y)] = true;
    };
    try std.testing.expectEqual([_]bool{ true, true, true, true }, seen);
}
