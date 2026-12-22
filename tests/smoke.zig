//! Headless CPU-versus-CPU match through the simulation and software renderer.
const std = @import("std");
const c = @import("c");
const battle = @import("battle");
const sim = battle.game;

test "1200 autoplay frames spawn enemies and save a screenshot" {
    var g: sim.Game = .{};
    var frame: battle.draw.Frame = .{};
    var bots = [2]battle.bot.Bot{ .{ .self = 0 }, .{ .self = 1 } };
    g.start();

    for (0..1200) |_| {
        const inputs = [2]sim.Input{ bots[0].update(&g), bots[1].update(&g) };
        if ((g.phase == .round_end or g.phase == .match_end) and g.timer == 0) g.activate();
        g.update(inputs);
        frame.render(&g);
        g.sound_count = 0;
    }

    try std.testing.expect(g.spawned > 0);
    try std.testing.expect(std.mem.indexOfNone(u32, &frame.pixels, &.{frame.pixels[0]}) != null);

    if (!c.SDL_CreateDirectory("zig-out/test-artifacts")) return error.SdlError;
    const surface = c.SDL_CreateSurfaceFrom(
        256,
        224,
        c.SDL_PIXELFORMAT_ARGB8888,
        &frame.pixels,
        256 * 4,
    ) orelse return error.SdlError;
    defer c.SDL_DestroySurface(surface);
    if (!c.SDL_SaveBMP(surface, "zig-out/test-artifacts/smoke.bmp")) return error.SdlError;
}
