// SDL callback integration follows Carl Åstholm's Breakout example (MIT).
const std = @import("std");
const c = @import("c");

const sim = @import("game.zig");
const Bot = @import("bot.zig").Bot;
const draw = @import("draw.zig");
const mixer = @import("audio.zig");

const allocator = std.heap.c_allocator;

const App = struct {
    window: ?*c.SDL_Window = null,
    renderer: ?*c.SDL_Renderer = null,
    texture: ?*c.SDL_Texture = null,
    game: sim.Game = .{},
    cpu: Bot = .{},
    frame: draw.Frame = .{},
    audio: mixer.Audio = .{},
    keys: [512]bool = @splat(false),
    pads: [2]?*c.SDL_Gamepad = .{ null, null },
    last: u64 = 0,
    acc: f64 = 0,
};

fn sdlAppInit(state: *?*anyopaque, _: [][*:0]u8) !c.SDL_AppResult {
    try errify(c.SDL_SetAppMetadata("SMB3 Battle Game", "0.1.0", "org.smb3.battle"));
    try errify(c.SDL_Init(c.SDL_INIT_VIDEO | c.SDL_INIT_GAMEPAD));
    const a = try allocator.create(App);
    a.* = .{};
    state.* = a;

    a.window = try errify(c.SDL_CreateWindow(
        "Super Mario Bros. 3 — Battle Game",
        1024,
        896,
        c.SDL_WINDOW_RESIZABLE,
    ));
    a.renderer = try errify(c.SDL_CreateRenderer(a.window, null));
    _ = c.SDL_SetRenderVSync(a.renderer, 1);
    try errify(c.SDL_SetRenderLogicalPresentation(
        a.renderer,
        256,
        224,
        c.SDL_LOGICAL_PRESENTATION_LETTERBOX,
    ));
    a.texture = try errify(c.SDL_CreateTexture(
        a.renderer,
        c.SDL_PIXELFORMAT_ARGB8888,
        c.SDL_TEXTUREACCESS_STREAMING,
        256,
        224,
    ));
    try errify(c.SDL_SetTextureScaleMode(a.texture, c.SDL_SCALEMODE_NEAREST));

    if (c.SDL_InitSubSystem(c.SDL_INIT_AUDIO)) a.audio = mixer.Audio.init();
    a.last = c.SDL_GetTicksNS();
    var count: c_int = 0;
    if (c.SDL_GetGamepads(&count)) |ids| {
        defer c.SDL_free(ids);
        for (0..@intCast(@min(count, 2))) |i| a.pads[i] = c.SDL_OpenGamepad(ids[i]);
    }

    std.log.info("SMB3 Battle ready: SDL {d}, {s}, {s}", .{
        c.SDL_GetVersion(),
        c.SDL_GetCurrentVideoDriver(),
        c.SDL_GetRendererName(a.renderer),
    });
    return c.SDL_APP_CONTINUE;
}

fn input(a: *App) [2]sim.Input {
    const k = &a.keys;
    var result = [2]sim.Input{
        .{
            .left = k[c.SDL_SCANCODE_F],
            .right = k[c.SDL_SCANCODE_H],
            .down = k[c.SDL_SCANCODE_G],
            .jump = k[c.SDL_SCANCODE_S],
            .run = k[c.SDL_SCANCODE_A],
        },
        .{
            .left = k[c.SDL_SCANCODE_LEFT],
            .right = k[c.SDL_SCANCODE_RIGHT],
            .down = k[c.SDL_SCANCODE_DOWN],
            .jump = k[c.SDL_SCANCODE_COMMA],
            .run = k[c.SDL_SCANCODE_M],
        },
    };
    for (a.pads, 0..) |pad, i| {
        const p = pad orelse continue;
        result[i].left = result[i].left or
            c.SDL_GetGamepadButton(p, c.SDL_GAMEPAD_BUTTON_DPAD_LEFT) or
            c.SDL_GetGamepadAxis(p, c.SDL_GAMEPAD_AXIS_LEFTX) < -10000;
        result[i].right = result[i].right or
            c.SDL_GetGamepadButton(p, c.SDL_GAMEPAD_BUTTON_DPAD_RIGHT) or
            c.SDL_GetGamepadAxis(p, c.SDL_GAMEPAD_AXIS_LEFTX) > 10000;
        result[i].jump = result[i].jump or
            c.SDL_GetGamepadButton(p, c.SDL_GAMEPAD_BUTTON_SOUTH) or
            c.SDL_GetGamepadButton(p, c.SDL_GAMEPAD_BUTTON_EAST);
        result[i].run = result[i].run or
            c.SDL_GetGamepadButton(p, c.SDL_GAMEPAD_BUTTON_WEST);
        result[i].down = result[i].down or
            c.SDL_GetGamepadButton(p, c.SDL_GAMEPAD_BUTTON_DPAD_DOWN);
    }
    return result;
}

fn sdlAppIterate(state: ?*anyopaque) !c.SDL_AppResult {
    const a: *App = @ptrCast(@alignCast(state.?));
    const now = c.SDL_GetTicksNS();
    a.acc += @min(0.2, @as(f64, @floatFromInt(now - a.last)) / 1e9);
    a.last = now;
    while (a.acc >= 1.0 / sim.tick_hz) : (a.acc -= 1.0 / sim.tick_hz) {
        var inputs = input(a);
        if (a.game.bot) inputs[1] = a.cpu.update(&a.game);
        a.game.update(inputs);
    }

    a.frame.render(&a.game);
    a.audio.update(&a.game);
    try errify(c.SDL_UpdateTexture(a.texture, null, &a.frame.pixels, 256 * 4));

    _ = c.SDL_SetRenderDrawColor(a.renderer, 8, 12, 12, 255);
    _ = c.SDL_RenderClear(a.renderer);
    const shake: f32 = if (a.game.shake == 0) 0 else if (a.game.shake % 2 == 0) 2 else -2;
    var dst: c.SDL_FRect = .{ .x = 0, .y = shake, .w = 256, .h = 224 };
    try errify(c.SDL_RenderTexture(a.renderer, a.texture, null, &dst));
    try errify(c.SDL_RenderPresent(a.renderer));
    c.SDL_Delay(1);
    return c.SDL_APP_CONTINUE;
}

fn keyAction(a: *App, key: c.SDL_Scancode) void {
    const g = &a.game;
    if (g.phase == .paused) {
        // The pause menu answers only to its cursor, ENTER, and ESC.
        switch (key) {
            c.SDL_SCANCODE_UP => g.navigate(-1),
            c.SDL_SCANCODE_DOWN => g.navigate(1),
            c.SDL_SCANCODE_RETURN => g.activate(),
            c.SDL_SCANCODE_ESCAPE => g.pause(),
            else => {},
        }
        return;
    }

    switch (key) {
        c.SDL_SCANCODE_RETURN, c.SDL_SCANCODE_SPACE => {
            if (g.phase == .playing) g.pause() else g.activate();
        },
        c.SDL_SCANCODE_P => g.pause(),
        c.SDL_SCANCODE_ESCAPE => {
            if (g.canPause()) g.pause() else if (g.phase != .title) g.phase = .title;
        },
        c.SDL_SCANCODE_R => {
            if (g.phase == .round_end or g.phase == .match_end) g.start();
        },
        c.SDL_SCANCODE_UP => g.navigate(-1),
        c.SDL_SCANCODE_LEFT, c.SDL_SCANCODE_RIGHT, c.SDL_SCANCODE_F, c.SDL_SCANCODE_H => {
            if ((g.phase == .round_end or g.phase == .match_end) and g.resultsInputReady()) {
                g.result_quit = !g.result_quit;
                g.sound(.select);
            }
        },
        c.SDL_SCANCODE_DOWN, c.SDL_SCANCODE_G => g.navigate(1),
        c.SDL_SCANCODE_F2 => a.audio.muted = !a.audio.muted,
        c.SDL_SCANCODE_F11 => {
            const windowed = c.SDL_GetWindowFlags(a.window) & c.SDL_WINDOW_FULLSCREEN == 0;
            _ = c.SDL_SetWindowFullscreen(a.window, windowed);
        },
        else => {},
    }
}

fn sdlAppEvent(state: ?*anyopaque, event: *c.SDL_Event) !c.SDL_AppResult {
    const a: *App = @ptrCast(@alignCast(state.?));
    switch (event.type) {
        c.SDL_EVENT_QUIT => return c.SDL_APP_SUCCESS,
        c.SDL_EVENT_KEY_DOWN => {
            const key = event.key.scancode;
            if (key >= 0 and key < 512) a.keys[@intCast(key)] = true;
            if (!event.key.repeat) keyAction(a, key);
        },
        c.SDL_EVENT_KEY_UP => {
            const key = event.key.scancode;
            if (key >= 0 and key < 512) a.keys[@intCast(key)] = false;
        },
        c.SDL_EVENT_WINDOW_FOCUS_LOST => {
            a.keys = @splat(false);
            if (a.game.phase == .playing) a.game.pause();
        },
        c.SDL_EVENT_GAMEPAD_ADDED => {
            for (&a.pads) |*p| if (p.* == null) {
                p.* = c.SDL_OpenGamepad(event.gdevice.which);
                break;
            };
        },
        c.SDL_EVENT_GAMEPAD_REMOVED => {
            for (&a.pads) |*p| {
                if (p.*) |pad| if (c.SDL_GetGamepadID(pad) == event.gdevice.which) {
                    c.SDL_CloseGamepad(pad);
                    p.* = null;
                };
            }
        },
        c.SDL_EVENT_GAMEPAD_BUTTON_DOWN => {
            switch (event.gbutton.button) {
                c.SDL_GAMEPAD_BUTTON_START => keyAction(a, c.SDL_SCANCODE_RETURN),
                c.SDL_GAMEPAD_BUTTON_BACK => keyAction(a, c.SDL_SCANCODE_ESCAPE),
                c.SDL_GAMEPAD_BUTTON_DPAD_LEFT, c.SDL_GAMEPAD_BUTTON_DPAD_RIGHT => {
                    const ended = a.game.phase == .round_end or a.game.phase == .match_end;
                    if (ended and a.game.resultsInputReady()) {
                        a.game.result_quit = !a.game.result_quit;
                    }
                },
                c.SDL_GAMEPAD_BUTTON_DPAD_UP => keyAction(a, c.SDL_SCANCODE_UP),
                c.SDL_GAMEPAD_BUTTON_DPAD_DOWN => keyAction(a, c.SDL_SCANCODE_DOWN),
                c.SDL_GAMEPAD_BUTTON_SOUTH => {
                    if (a.game.phase != .playing) keyAction(a, c.SDL_SCANCODE_RETURN);
                },
                else => {},
            }
        },
        else => {},
    }
    return c.SDL_APP_CONTINUE;
}

fn sdlAppQuit(state: ?*anyopaque, result: anyerror!c.SDL_AppResult) void {
    if (result) |_| {} else |err| std.log.err("{s}: {s}", .{ @errorName(err), c.SDL_GetError() });
    if (state) |ptr| {
        const a: *App = @ptrCast(@alignCast(ptr));
        a.audio.deinit();
        for (a.pads) |p| if (p) |pad| c.SDL_CloseGamepad(pad);
        if (a.texture) |v| c.SDL_DestroyTexture(v);
        if (a.renderer) |v| c.SDL_DestroyRenderer(v);
        if (a.window) |v| c.SDL_DestroyWindow(v);
        allocator.destroy(a);
    }
    c.SDL_Quit();
}

/// Converts the return value of an SDL function to an error union.
inline fn errify(value: anytype) error{SdlError}!switch (@typeInfo(@TypeOf(value))) {
    .bool => void,
    .pointer, .optional => @TypeOf(value.?),
    .int => |info| switch (info.signedness) {
        .signed => @TypeOf(@max(0, value)),
        .unsigned => @TypeOf(value),
    },
    else => @compileError("unerrifiable type: " ++ @typeName(@TypeOf(value))),
} {
    return switch (@typeInfo(@TypeOf(value))) {
        .bool => if (!value) error.SdlError,
        .pointer, .optional => value orelse error.SdlError,
        .int => |info| switch (info.signedness) {
            .signed => if (value >= 0) @max(0, value) else error.SdlError,
            .unsigned => if (value != 0) value else error.SdlError,
        },
        else => comptime unreachable,
    };
}

//#region SDL main callbacks boilerplate

pub fn main() !u8 {
    var empty_argv: [0:null]?[*:0]u8 = .{};
    const status: u8 = @truncate(@as(
        c_uint,
        @bitCast(c.SDL_RunApp(empty_argv.len, @ptrCast(&empty_argv), sdlMainC, null)),
    ));

    return app_err.load() orelse status;
}

fn sdlMainC(argc: c_int, argv: ?[*:null]?[*:0]u8) callconv(.c) c_int {
    return c.SDL_EnterAppMainCallbacks(
        argc,
        @ptrCast(argv),
        sdlAppInitC,
        sdlAppIterateC,
        sdlAppEventC,
        sdlAppQuitC,
    );
}

fn sdlAppInitC(
    appstate: ?*?*anyopaque,
    argc: c_int,
    argv: ?[*:null]?[*:0]u8,
) callconv(.c) c.SDL_AppResult {
    return sdlAppInit(appstate.?, @ptrCast(argv.?[0..@intCast(argc)])) catch |err| {
        return app_err.store(err);
    };
}

fn sdlAppIterateC(appstate: ?*anyopaque) callconv(.c) c.SDL_AppResult {
    return sdlAppIterate(appstate) catch |err| app_err.store(err);
}

fn sdlAppEventC(appstate: ?*anyopaque, event: ?*c.SDL_Event) callconv(.c) c.SDL_AppResult {
    return sdlAppEvent(appstate, event.?) catch |err| app_err.store(err);
}

fn sdlAppQuitC(appstate: ?*anyopaque, result: c.SDL_AppResult) callconv(.c) void {
    sdlAppQuit(appstate, app_err.load() orelse result);
}

var app_err: ErrorStore = .{};

const ErrorStore = struct {
    const status_not_stored = 0;
    const status_storing = 1;
    const status_stored = 2;

    status: c.SDL_AtomicInt = .{ .value = status_not_stored },
    err: anyerror = undefined,
    trace_index: usize = undefined,
    trace_addrs: [32]usize = undefined,

    fn store(es: *ErrorStore, err: anyerror) c.SDL_AppResult {
        if (c.SDL_CompareAndSwapAtomicInt(&es.status, status_not_stored, status_storing)) {
            es.err = err;

            if (@errorReturnTrace()) |src_trace| {
                es.trace_index = src_trace.index;
                const len = @min(es.trace_addrs.len, src_trace.instruction_addresses.len);
                @memcpy(es.trace_addrs[0..len], src_trace.instruction_addresses[0..len]);
            }

            _ = c.SDL_SetAtomicInt(&es.status, status_stored);
        }

        return c.SDL_APP_FAILURE;
    }

    fn load(es: *ErrorStore) ?anyerror {
        if (c.SDL_GetAtomicInt(&es.status) != status_stored) return null;

        if (@errorReturnTrace()) |dst_trace| {
            dst_trace.index = es.trace_index;
            const len = @min(dst_trace.instruction_addresses.len, es.trace_addrs.len);
            @memcpy(dst_trace.instruction_addresses[0..len], es.trace_addrs[0..len]);
        }

        return es.err;
    }
};

//#endregion SDL main callbacks boilerplate
