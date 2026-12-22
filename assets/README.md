# Assets

Everything here is embedded into the executable at build time (`addAssets` in
`build.zig`); nothing is read from disk at run time. Integers are unsigned
little-endian, and every offset is an absolute byte offset into its own file.
Graphics, fonts, and audio were extracted from the cartridge image with SHA-256
`a8806bfe07cd3c9945d9fd3fcea932ae1cd671cab5cae12bb7a2ae726cbf9175`.

| File | Import | Read through |
| --- | --- | --- |
| `game.bin` | `game_assets` | `src/assets.zig`: `image(id)`, `Image.pixel`, `Image.eql` |
| `layout.zig` | `game_layout` | `assets.layout`: named image ids into `game.bin` |
| `fonts.bin` | `game_fonts` | `src/fonts.zig`: `glyph(face, char)`, `Glyph.pixel` |
| `results.bin` | `game_results` | `src/results.zig`: `paint` |
| `music.bin` | `game_music` | `src/assets.zig`: `music(track)` |
| `sounds.bin` | `game_sounds` | `src/audio.zig`: one clip per `game.Sound` value |

## Images: `game.bin`

Always pick images by name from `layout.zig`, never by id arithmetic; several
names deliberately alias the same image. Player poses are
`layout.players[player][size][pose]` (Mario/Luigi, small/big).

```zig
const art = @import("assets.zig");
const im = art.image(art.layout.players[0][1][0]);
const rgba = im.pixel(x, y); // *const [4]u8; alpha 0 is transparent
```

`Frame.blit` in `src/draw.zig` draws an image into the framebuffer.

Format `SMB3BAT2`: header of magic, image count, tile count, then offsets of
the image directory, the tilemaps, the tile pool, and the file size (u32 each,
from byte 8). A directory entry is `{ tilemap offset, width, height }`; a
tilemap holds `ceil(w/8) * ceil(h/8)` u16 tile ids in row order; a tile is
8×8 RGBA8, 256 bytes.

## Text: `fonts.bin`

Three faces from the original game, each an 8×8 cell with an 8-pixel advance
(`fonts.advance`) and a 10-pixel line height (`fonts.line_height`):

| Face | Characters | Look |
| --- | --- | --- |
| `.dialogue` | `A–Z a–z 0–9`, space, `! ? ' . ,` | Plain letters; digits carry an outline |
| `.letter` | `A–Z a–z`, space, `! ? ' . ,` | Same as `.dialogue` except `a`, `h`, `'`, `.`, `,` |
| `.display` | `A–Z`, space | Outlined capitals with a shaded lower band |

Every other character, including `/ : + - > ( )` and anything ≥ 128, is
missing. Draw menu text with `Frame.text` / `Frame.center`: they take the
string at comptime, so a character the face lacks fails the build.

```zig
f.center(.display, 76, "PAUSED", .{ .fg = 0xffffdb43 }, 2);
f.text(.dialogue, 16, 56, "5 coins win a round.", .{ .fg = 0xffd8e8d8 }, 1);
```

A glyph pixel is a role, not a color: 0 transparent, 1 foreground, 2 accent,
3 outline. `Ink` maps roles 1–3 to ARGB colors.

Format `SMB3FNT1`: after the magic come the face count (3) and glyph count
(99) as u32, the map length (128) as u16, cell width and height (8, 8) as u8,
then u32 offsets of the character maps, the glyph pool, and the file size.
Each face, in `Face` order, has a 128-entry u16 map from ASCII code to glyph
id, with `0xffff` for missing. A glyph is 16 bytes: two bytes per row, four
2-bit pixels per byte, leftmost pixel in bits 7–6.

Glyph ids follow from the coverage above:

| Ids | Glyphs |
| --- | --- |
| 0 | space, shared by all faces |
| 1–26, 27–52 | `.dialogue` `a–z`, then `A–Z`; shared by `.letter` except `a`, `h` |
| 53–62 | `.dialogue` `0–9` |
| 63, 64 | `!`, `?` for both `.dialogue` and `.letter` |
| 65–67 | `.dialogue` `'`, `.`, `,` |
| 68–72 | `.letter` `a`, `h`, `'`, `.`, `,` |
| 73–98 | `.display` `A–Z` |

## Results screen: `results.bin`

Use `results.paint`; it composes the round/match results page, animates heads,
medals, digits, and name colors, and decodes SNES tiles to ARGB.

Format `SMB3RES2`: u32 tile count and map-row count, then u32 offsets (from
byte 16) of the 4bpp SNES tile pool (32 bytes per tile), the map-row pool (32
SNES tilemap words per row), four pages of 32 row ids (round-Mario,
round-Luigi, match-Mario, match-Luigi), the 128-entry BGR555 palette, head
poses (2 players × 6 poses × 4 × 5 words), large digits (10 × 2 × 2 words),
name colors (16), star colors (4), the medal/blank/arrow tilemap words, and the
file size.

## Audio: `music.bin`, `sounds.bin`

Raw signed 16-bit stereo PCM at 32040 Hz, without WAV headers. `SMB3MUS1`
holds `{ offset, length, loop start }` per track from byte 8: 0 first round,
1 later rounds, 2 round end, 3 match end. `SMB3SFX1` holds `{ offset, length }`
per `game.Sound` value from byte 8.
