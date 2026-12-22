//! Mix pre-rendered original SPC samples. No SNES/APU emulation at runtime.
const std = @import("std");
const c = @import("c");

const art = @import("assets.zig");
const sim = @import("game.zig");

const sounds = @embedFile("game_sounds");

const Voice = struct { sample: []const u8 = &.{}, cursor: usize = 0 };

pub const Audio = struct {
    stream: ?*c.SDL_AudioStream = null,
    muted: bool = false,
    cursor: usize = 0,
    track: usize = 99,
    round: u16 = 0,
    voices: [8]Voice = @splat(.{}),

    pub fn init() Audio {
        const spec: c.SDL_AudioSpec = .{ .format = c.SDL_AUDIO_S16, .channels = 2, .freq = 32040 };
        const stream = c.SDL_OpenAudioDeviceStream(
            c.SDL_AUDIO_DEVICE_DEFAULT_PLAYBACK,
            &spec,
            null,
            null,
        ) orelse return .{};
        _ = c.SDL_ResumeAudioStreamDevice(stream);
        return .{ .stream = stream };
    }

    pub fn deinit(a: *Audio) void {
        if (a.stream) |s| c.SDL_DestroyAudioStream(s);
    }

    fn trigger(a: *Audio, s: sim.Sound) void {
        const d = 8 + @as(usize, @backingInt(s)) * 8;
        const off = std.mem.readInt(u32, sounds[d..][0..4], .little);
        const len = std.mem.readInt(u32, sounds[d + 4 ..][0..4], .little);
        const v: Voice = .{ .sample = sounds[off..][0..len] };
        for (&a.voices) |*slot| if (slot.cursor >= slot.sample.len) {
            slot.* = v;
            return;
        };
        a.voices[0] = v;
    }

    pub fn update(a: *Audio, g: *sim.Game) void {
        for (g.sounds[0..g.sound_count]) |s| a.trigger(s);
        g.sound_count = 0;
        const stream = a.stream orelse return;

        var desired: usize = if (g.phase == .playing or g.phase == .ready)
            (if (g.round == 1) @as(usize, 0) else 1)
        else if (g.phase == .round_end and g.timer <= 16)
            2
        else if (g.phase == .match_end and g.timer <= 16)
            3
        else
            99;
        if (g.phase == .paused) desired = a.track;
        if (desired == 3 and a.track == 2 and a.round == g.round) desired = 2;
        if (desired != a.track or a.round != g.round) {
            a.track = desired;
            a.cursor = 0;
            a.round = g.round;
        }

        var music = art.music(if (a.track < 4) a.track else 0);
        var buffer: [2048]i16 = undefined;
        while (c.SDL_GetAudioStreamQueued(stream) < 8192) {
            for (0..buffer.len / 2) |i| {
                const playing = a.track < 4;
                for (0..2) |channel| {
                    const off = @min(a.cursor + channel * 2, music.pcm.len - 2);
                    const pcm: i32 = std.mem.readInt(i16, music.pcm[off..][0..2], .little);
                    var value: i32 = if (playing) @divTrunc(pcm * 3, 4) else 0;
                    for (&a.voices) |*v| {
                        const at = v.cursor + channel * 2;
                        if (at + 2 <= v.sample.len) {
                            value += std.mem.readInt(i16, v.sample[at..][0..2], .little);
                        }
                    }
                    buffer[i * 2 + channel] = if (a.muted or g.phase == .paused)
                        0
                    else
                        @intCast(std.math.clamp(value, -32767, 32767));
                }

                for (&a.voices) |*v| {
                    if (g.phase != .paused and v.cursor < v.sample.len) v.cursor += 4;
                }

                if (playing and g.phase != .paused) {
                    a.cursor += 4;
                    if (a.cursor >= music.pcm.len) {
                        if (music.loop_start < music.pcm.len) {
                            a.cursor = music.loop_start;
                        } else {
                            a.track = 2;
                            a.cursor = 0;
                            music = art.music(2);
                        }
                    }
                }
            }
            if (!c.SDL_PutAudioStreamData(stream, &buffer, @sizeOf(@TypeOf(buffer)))) break;
        }
    }
};
