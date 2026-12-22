//! A 256x224 software framebuffer, matching the SNES battle viewport.
const std = @import("std");

const sim = @import("game.zig");
const art = @import("assets.zig");
const fonts = art.fonts;

pub const width = 256;
pub const height = 224;

/// Colors for a glyph's nonzero pixel roles: foreground, accent, outline.
pub const Ink = struct { fg: u32, accent: u32 = 0xffe8b048, outline: u32 = 0xff182028 };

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
            const p = img.pixel(sx, sy);
            if (p[3] == 0) continue;
            f.pixels[@intCast(dy * width + dx)] = rgb(p);
        };
    }

    /// Draws `s` in an original 8x8 face. Text is comptime so a character the
    /// face lacks is a compile error rather than a silent gap.
    pub fn text(
        f: *Frame,
        comptime face: fonts.Face,
        x: i32,
        y: i32,
        comptime s: []const u8,
        ink: Ink,
        scale: i32,
    ) void {
        const glyphs = comptime lookup(face, s);
        const colors = [_]u32{ 0, ink.fg, ink.accent, ink.outline };
        for (glyphs, 0..) |g, n| {
            const cx = x + @as(i32, @intCast(n)) * fonts.advance * scale;
            for (0..fonts.height) |yy| for (0..fonts.width) |xx| {
                const role = g.pixel(xx, yy);
                if (role == 0) continue;
                const px = cx + @as(i32, @intCast(xx)) * scale;
                const py = y + @as(i32, @intCast(yy)) * scale;
                f.rect(px, py, scale, scale, colors[role]);
            };
        }
    }

    fn center(
        f: *Frame,
        comptime face: fonts.Face,
        y: i32,
        comptime s: []const u8,
        ink: Ink,
        scale: i32,
    ) void {
        const w = @as(i32, @intCast(s.len)) * fonts.advance * scale;
        f.text(face, @divTrunc(width - w, 2), y, s, ink, scale);
    }

    /// Right-pointing menu cursor, 4x7 pixels.
    fn cursor(f: *Frame, x: i32, y: i32, col: u32) void {
        for (0..4) |i| {
            const n: i32 = @intCast(i);
            f.rect(x + n, y + n, 1, 7 - 2 * n, col);
        }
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
                const p = im.pixel(@intCast(xx), @intCast(yy));
                f.rect(xx, yy, 1, 1, rgb(p));
            }
        }
    }

    fn actor(f: *Frame, g: *const sim.Game, a: sim.Actor, slot: usize) void {
        const kind: usize = @min(a.kind, 19);
        const shift: u5 = if (a.kind == 3 or a.kind == 19) 2 else 3;
        const fr: usize = @intCast((a.anim >> shift) & 3);
        const wobble = a.state == .flipped and a.timer < 192 and (g.tick / 4) % 2 == 0;
        const x = @divFloor(a.x, 16) - 8 + @as(i32, if (wobble) 1 else 0);
        const y = @divFloor(a.y, 16) - 40;

        // Capture includes the separate Koopa head entries above the body.
        const orientation: usize = @intFromBool(a.shell_upright);
        const shell_frame: usize = (g.play_tick >> 2) & 3;
        const turn_row: usize = if (a.kind == 2) 1 else if (a.kind == 10) 2 else 0;
        const id: usize = if (a.pickup_timer > 0)
            art.layout.pickup[slot % 12]
        else if (a.turning)
            art.layout.turn[turn_row][@min(a.turn_phase, 5)]
        else if (a.state == .shell)
            (if (a.shell_upright)
                art.layout.shell_upright[shell_frame]
            else
                art.layout.shell_frames[shell_frame])
        else if (a.kind == 10 and (a.state == .flipped or a.state == .dead))
            art.layout.koopa_rest[orientation]
        else if (a.state == .flipped or a.state == .dead) switch (a.kind) {
            0 => art.layout.flipped_frames[0][fr],
            2 => art.layout.flipped_frames[1][fr],
            3 => art.layout.flipped_frames[2][fr],
            else => art.layout.actor_frames[kind][fr],
        } else if (a.kind == 2 and a.hits > 0)
            art.layout.angry_crab[fr]
        else if (a.kind == 0 and a.speed > 6)
            art.layout.fast_spiny[fr]
        else
            art.layout.actor_frames[kind][fr];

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

        const shown = if (g.phase == .paused) g.previous_phase else g.phase;
        const ended = shown == .round_end or shown == .match_end;
        if (ended and g.players[g.winner].coins >= 5) {
            const x: i32 = if (g.winner == 0) 52 else 140;
            f.backgroundPatch(art.layout.backdrops[variant], x, 12, 64, 16);
            const wave = art.layout.hud_wave[g.winner][(g.victory_tick / 4) % 12];
            f.blit(wave, x, 12, false, false);
        }
    }

    fn results(f: *Frame, g: *const sim.Game, name_phase: usize) void {
        @import("results.zig").paint(&f.pixels, g, name_phase == 4);
    }

    fn resultPanels(f: *Frame, g: *const sim.Game, step: u8, name_phase: usize) void {
        var result: Frame = .{};
        result.results(g, name_phase);

        // Mode 2 offset-per-tile scrolling ($25:F9C2): the outer columns
        // sample the two halves of BG1's results page. The original covers
        // the first column with 28 black 8x8 OAM entries; this port shows it.
        const edge: usize = @as(usize, step) * 8;
        for (0..height) |y| for (0..width) |x| {
            const sx: usize = if (x < edge)
                x + 128 - edge
            else if (x >= 256 - edge)
                x - 128 + edge
            else
                continue;
            f.pixels[y * width + x] = result.pixels[y * width + sx];
        };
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
            const blink = p.invincible > 0 and (g.tick / 4) % 2 == 0;
            if (p.gone or (!p.dead and !ended and blink)) continue;

            const step = (p.anim / 256) % 4;
            const walk = if (p.big)
                ([_]usize{ 2, 1, 2, 3 })[step]
            else
                ([_]usize{ 1, 2, 1, 2 })[step];
            const pose: usize = if (p.crouch)
                5
            else if (!p.ground)
                4
            else if (p.vx != 0)
                walk
            else
                0;
            const still = p.ground and p.vx == 0 and p.floor_stun == 0;
            const winning = ended and g.winner == i and still;
            const size: usize = @intFromBool(p.big);
            const id = if (p.dead)
                art.layout.death[i]
            else if (p.stun_pose)
                art.layout.stomped[i][size]
            else if (p.kick_timer > 0)
                art.layout.kick[i][size]
            else if (winning)
                art.layout.win[i][size]
            else if (p.skidding)
                art.layout.skid[i][size]
            else
                art.layout.players[i][size][pose];

            const kicking = p.kick_timer > 0 and !p.dead and !p.stun_pose;
            const x = @divFloor(p.x, 16) - @as(i32, if (kicking) 8 else 0);
            const y = @divFloor(p.y, 16) - 32;
            const flip = p.facing_left and !p.dead and !winning;
            f.blit(id, x, y, flip, false);
            if (x < 0) f.blit(id, x + 256, y, flip, false);
        }

        switch (g.phase) {
            .title => {
                f.shade();
                f.panel(19, 36, 218, 154);

                // Two blocks, title (30 px) and menu (46 px), spaced evenly in the panel.
                const gap = (154 - 30 - 46) / 3;
                const title_y = 36 + gap;
                f.center(.dialogue, title_y, "SUPER MARIO BROS. 3", .{ .fg = 0xfff8d878 }, 1);
                f.center(.display, title_y + 14, "BATTLE GAME", .{ .fg = 0xffffffff }, 2);

                const menu_y = title_y + 30 + gap;
                const items = .{ "2 PLAYERS", "1 PLAYER VS CPU", "HOW TO PLAY" };
                inline for (items, 0..) |s, i| {
                    const y: i32 = menu_y + @as(i32, @intCast(i)) * 19;
                    const col: u32 = if (g.menu == i) 0xffffdb43 else 0xffb8c8b8;
                    f.text(.dialogue, 48, y, s, .{ .fg = col }, 1);
                    if (g.menu == i) f.cursor(36, y, col);
                }
            },
            .ready => {
                const id = if (g.round == 1 and g.timer > 136)
                    art.layout.caption_five
                else
                    art.layout.caption_round[@min(g.round - 1, 8)];
                f.blit(id, 0, 104, false, false);
            },
            .paused => {
                f.shade();
                f.panel(31, 57, 194, 110);
                f.center(.display, 73, "PAUSED", .{ .fg = 0xffffdb43 }, 2);

                // Left-aligned column; the widest option (17 characters) sits centered.
                const left = 31 + (194 - 17 * fonts.advance) / 2;
                const options = .{ "RESUME GAME", "RESTART GAME", "EXIT TO MAIN MENU" };
                inline for (options, 0..) |s, i| {
                    const y: i32 = 105 + @as(i32, @intCast(i)) * 19;
                    const selected = @backingInt(g.pause_menu) == i;
                    const col: u32 = if (selected) 0xffffdb43 else 0xffb8c8b8;
                    f.text(.dialogue, left, y, s, .{ .fg = col }, 1);
                    if (selected) f.cursor(left - 12, y, col);
                }
            },
            .round_end, .match_end => {
                const caption = art.layout.victory_caption[g.winner][@min(g.victory_tick / 4, 3)];
                f.blit(caption, 0, 104, false, false);
            },
            .help => {
                f.shade();
                f.panel(19, 36, 218, 154);
                f.center(.display, 50, "HOW TO PLAY", .{ .fg = 0xffffdb43 }, 2);

                // Action labels, then each player's key centered in its column.
                const columns = [_]i32{ 116, 196 };
                const header: Ink = .{ .fg = 0xffffdb43 };
                f.text(.dialogue, columns[0] - 32, 84, "Player 1", header, 1);
                f.text(.dialogue, columns[1] - 32, 84, "Player 2", header, 1);
                const rows = .{
                    .{ "Left", "F", "Left" },
                    .{ "Right", "H", "Right" },
                    .{ "Crouch", "G", "Down" },
                    .{ "Jump", "S", "Comma" },
                    .{ "Run", "A", "M" },
                };
                inline for (rows, 0..) |row, i| {
                    const y = 104 + @as(i32, @intCast(i)) * 16;
                    f.text(.dialogue, 32, y, row[0], .{ .fg = 0xffb8c8b8 }, 1);
                    inline for (columns, 1..) |x, c| {
                        const key = row[c];
                        const left = x - @as(i32, key.len * fonts.advance / 2);
                        f.text(.dialogue, left, y, key, .{ .fg = 0xffffffff }, 1);
                    }
                }
            },
            else => {},
        }
    }
};

fn rgb(p: *const [4]u8) u32 {
    return 0xff000000 | (@as(u32, p[0]) << 16) | (@as(u32, p[1]) << 8) | p[2];
}

fn lookup(comptime face: fonts.Face, comptime s: []const u8) [s.len]fonts.Glyph {
    @setEvalBranchQuota(10_000);
    var glyphs: [s.len]fonts.Glyph = undefined;
    for (s, &glyphs) |ch, *g| g.* = fonts.glyph(face, ch) orelse
        @compileError(std.fmt.comptimePrint("{s} font has no '{c}'", .{ @tagName(face), ch }));
    return glyphs;
}
