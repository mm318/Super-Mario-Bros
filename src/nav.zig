//! Travel-time estimates for the computer player: how many ticks a runner needs
//! to get from one spot in the arena to another, or to a spot from which a
//! platform can be bumped. Link costs were measured with the real physics.
const std = @import("std");
const sim = @import("game.zig");

/// Walkable surfaces, joined across the screen wrap.
pub const Surface = enum(u8) { top, middle, side, lower, floor };

const surface_count = std.meta.tags(Surface).len;
const bucket_px = 8;
const buckets = 256 / bucket_px;

/// Running speed in pixels per tick, a little under the real cap.
const run_speed = 1.75;

pub const unreachable_ticks = 255;

const Span = struct {
    left: i32,
    len: i32,
    y: i32,

    /// Distance along the span, which may run a few pixels past either end.
    fn along(s: Span, x: i32) i32 {
        const d = @mod(x - s.left, 256);
        return if (s.len < 256 and d > s.len + @divFloor(256 - s.len, 2)) d - 256 else d;
    }

    fn covers(s: Span, x: i32, slack: i32) bool {
        if (s.len >= 256) return true;
        const d = s.along(x);
        return d >= -slack and d <= s.len + slack;
    }
};

const spans = [surface_count]Span{
    .{ .left = 160, .len = 192, .y = 48 },
    .{ .left = 64, .len = 128, .y = 96 },
    .{ .left = 224, .len = 64, .y = 112 },
    .{ .left = 160, .len = 192, .y = 160 },
    .{ .left = 0, .len = 256, .y = 208 },
};

pub const Spot = struct {
    surface: Surface,
    x: i32,

    fn index(s: Spot) usize {
        const bucket: usize = @intCast(@divFloor(@mod(s.x, 256), bucket_px));
        return @backingInt(s.surface) * @as(usize, buckets) + bucket;
    }
};

const Link = struct { from: Surface, from_x: i32, to: Surface, to_x: i32, cost: f32 };

/// Left-half links; the arena is symmetric, so each also exists mirrored.
const half_links = [_]Link{
    // Stepping off an end.
    .{ .from = .top, .from_x = 96, .to = .middle, .to_x = 106, .cost = 22 },
    .{ .from = .middle, .from_x = 62, .to = .side, .to_x = 36, .cost = 20 },
    .{ .from = .middle, .from_x = 62, .to = .lower, .to_x = 44, .cost = 22 },
    .{ .from = .side, .from_x = 34, .to = .lower, .to_x = 48, .cost = 20 },
    .{ .from = .lower, .from_x = 98, .to = .floor, .to_x = 114, .cost = 18 },
    // Climbing around an end.
    .{ .from = .floor, .from_x = 112, .to = .lower, .to_x = 100, .cost = 28 },
    .{ .from = .lower, .from_x = 50, .to = .middle, .to_x = 64, .cost = 30 },
    .{ .from = .lower, .from_x = 44, .to = .side, .to_x = 36, .cost = 26 },
    .{ .from = .side, .from_x = 34, .to = .middle, .to_x = 62, .cost = 22 },
    .{ .from = .middle, .from_x = 110, .to = .top, .to_x = 98, .cost = 28 },
    // Leaping the gap within a tier.
    .{ .from = .top, .from_x = 98, .to = .top, .to_x = 158, .cost = 42 },
    .{ .from = .lower, .from_x = 98, .to = .lower, .to_x = 158, .cost = 36 },
};

const links = blk: {
    var all: [half_links.len * 2]Link = undefined;
    for (half_links, 0..) |l, i| {
        all[i * 2] = l;
        all[i * 2 + 1] = l;
        all[i * 2 + 1].from_x = 256 - l.from_x;
        all[i * 2 + 1].to_x = 256 - l.to_x;
    }
    break :blk all;
};

/// Places to bump a platform from: standing on `from` anywhere in the range,
/// the head meets `target` after `rise` ticks.
const BumpZone = struct { target: Surface, from: Surface, left: i32, len: i32, rise: f32 };

const bump_zones = [_]BumpZone{
    .{ .target = .top, .from = .middle, .left = 64, .len = 32, .rise = 3 },
    .{ .target = .top, .from = .middle, .left = 160, .len = 32, .rise = 3 },
    .{ .target = .top, .from = .side, .left = 224, .len = 64, .rise = 7 },
    .{ .target = .top, .from = .lower, .left = 34, .len = 28, .rise = 30 },
    .{ .target = .top, .from = .lower, .left = 194, .len = 28, .rise = 30 },
    .{ .target = .middle, .from = .lower, .left = 64, .len = 36, .rise = 9 },
    .{ .target = .middle, .from = .lower, .left = 156, .len = 36, .rise = 9 },
    .{ .target = .side, .from = .lower, .left = 224, .len = 64, .rise = 4 },
    .{ .target = .lower, .from = .floor, .left = 160, .len = 192, .rise = 4 },
};

/// Pixels either side of the struck point within which a bump still connects.
const bump_reach = 16;

fn walk(s: Surface, a: i32, b: i32) f32 {
    const span = spans[@backingInt(s)];
    var d: i32 = @intCast(@abs(span.along(a) - span.along(b)));
    if (span.len >= 256) d = @min(d, 256 - d);
    return @as(f32, @floatFromInt(d)) / run_speed;
}

const Table = [surface_count * buckets][surface_count * buckets]u8;

pub const Map = struct {
    /// Ticks between bucketed spots, then from a spot to bumping one.
    travel: Table = undefined,
    bump: Table = undefined,
    ready: bool = false,

    pub fn init(m: *Map) void {
        if (m.ready) return;
        m.ready = true;

        // Shortest times from each link's start to each link's end.
        var hop: [links.len][links.len]f32 = undefined;
        for (&hop, links) |*row, a| for (row, links) |*cell, b| {
            cell.* = if (a.to == b.from) a.cost + walk(a.to, a.to_x, b.from_x) + b.cost else 1e6;
        };
        for (&hop, links, 0..) |*row, a, i| row[i] = a.cost;
        for (0..links.len) |k| for (0..links.len) |i| for (0..links.len) |j| {
            // Paths i..k and k..j both contain link k.
            hop[i][j] = @min(hop[i][j], hop[i][k] + hop[k][j] - links[k].cost);
        };

        for (0..surface_count * buckets) |i| {
            const from = spotAt(i);
            for (0..surface_count * buckets) |j| {
                const to = spotAt(j);
                var best: f32 = if (from.surface == to.surface)
                    walk(from.surface, from.x, to.x)
                else
                    1e6;
                for (links, 0..) |a, n| {
                    if (a.from != from.surface) continue;
                    const start = walk(a.from, from.x, a.from_x);
                    if (start >= best) continue;
                    for (links, 0..) |b, k| if (b.to == to.surface) {
                        best = @min(best, start + hop[n][k] + walk(b.to, b.to_x, to.x));
                    };
                }
                m.travel[i][j] = clampTicks(best);
            }
        }

        for (0..surface_count * buckets) |i| for (0..surface_count * buckets) |j| {
            const target = spotAt(j);
            var best: f32 = 1e6;
            for (bump_zones) |z| {
                if (z.target != target.surface) continue;
                const zone: Span = .{ .left = z.left, .len = z.len, .y = 0 };
                const d = zone.along(target.x);
                const stand = std.math.clamp(d, 2, z.len - 2);
                if (@abs(stand - d) > bump_reach) continue;
                const at: Spot = .{ .surface = z.from, .x = z.left + stand };
                const ticks: f32 = @floatFromInt(m.travel[i][at.index()]);
                best = @min(best, ticks + z.rise);
            }
            m.bump[i][j] = clampTicks(best);
        };
    }
};

fn clampTicks(t: f32) u8 {
    return @intFromFloat(@min(t, unreachable_ticks));
}

fn spotAt(i: usize) Spot {
    return .{
        .surface = @fromBackingInt(@as(u8, @intCast(i / buckets))),
        .x = @as(i32, @intCast(i % buckets)) * bucket_px + bucket_px / 2,
    };
}

/// Center of a body in pixels, wrapped into the arena.
pub fn centerX(x: i32) i32 {
    return @mod(@divFloor(x, 16) + 8, 256);
}

/// Shortest signed distance from `a` to `b` across the wrap.
pub fn offset(a: i32, b: i32) i32 {
    return @mod(b - a + 128, 256) - 128;
}

pub fn surfaceY(s: Surface) i32 {
    return spans[@backingInt(s)].y;
}

/// The surface a body with its feet at pixel `y` stands on or will land on.
pub fn below(x: i32, y: i32) Spot {
    for (std.meta.tags(Surface)) |s| {
        const span = spans[@backingInt(s)];
        if (y < span.y + 6 and span.covers(x, 4)) return .{ .surface = s, .x = x };
    }
    return .{ .surface = .floor, .x = x };
}

/// Whether a runner standing on `from` would strike `target` by jumping now.
pub fn underneath(from: Spot, target: Spot) bool {
    for (bump_zones) |z| {
        const zone: Span = .{ .left = z.left, .len = z.len, .y = 0 };
        if (z.from == from.surface and z.target == target.surface and
            zone.covers(from.x, 0)) return @abs(offset(from.x, target.x)) < 14;
    }
    return false;
}

/// Where a player will be ready to move from, and how long that takes.
pub const Start = struct {
    const Landing = struct { spot: Spot, delay: i32 };

    /// Straight down, and the ledges a jump in progress can still make.
    landing: Landing,
    ledges: [2]?Landing = .{ null, null },
    /// Horizontal speed in sixteenths of a pixel per tick.
    vx: i32,

    pub fn of(p: sim.Player) Start {
        const x = centerX(p.x);
        const feet = @divFloor(p.y, 16);
        // A stomp or a bump from below freezes the controls until it wears off.
        if (p.ground) return .{
            .landing = .{ .spot = below(x, feet), .delay = p.floor_stun },
            .vx = p.vx,
        };

        // Ride out the fall, drifting at the current speed.
        const ground_y = surfaceY(below(x, feet).surface);
        var y = p.y;
        var vy = p.vy;
        var delay: i32 = 0;
        while (@divFloor(y, 16) < ground_y and delay < 60) : (delay += 1) {
            y += vy;
            if (vy < 64) vy += 5;
        }
        const drift = @mod(x + @divTrunc(p.vx * @min(delay, 12), 16), 256);
        return .{
            .landing = .{
                .spot = below(drift, @min(feet, ground_y)),
                .delay = delay + p.floor_stun,
            },
            .ledges = if (p.vy < 0 and p.floor_stun == 0)
                ledgesAbove(x, feet, p.vy)
            else
                .{ null, null },
            .vx = p.vx,
        };
    }

    fn ledgesAbove(x: i32, feet: i32, vy: i32) [2]?Landing {
        // Holding the button, gravity is 2 on the way up and 5 on the way down.
        const apex = feet - @divFloor(vy * vy, 4 * 16);
        var found: [2]?Landing = .{ null, null };
        var count: usize = 0;
        // From the lowest up, so that anything overhead ends the search.
        var i: usize = spans.len;
        while (i > 0 and count < found.len) {
            i -= 1;
            const span = spans[i];
            if (span.y >= feet or span.y <= apex + 1) continue;
            const d = span.along(x);
            const past = if (d < 0) -d else d - span.len;
            if (past <= 0) break; // Underneath: the head hits it first.

            const fall = std.math.sqrt(@as(u32, @intCast(@divFloor((span.y - apex) * 32, 5))));
            const delay = @divFloor(-vy, 2) + fall;
            if (past > delay) continue;
            const edge = if (d < 0) span.left + 2 else span.left + span.len - 2;
            found[count] = .{
                .spot = .{ .surface = @fromBackingInt(@as(u8, @intCast(i))), .x = @mod(edge, 256) },
                .delay = delay,
            };
            count += 1;
        }
        return found;
    }

    pub fn time(s: Start, m: *const Map, to: Spot) i32 {
        return s.quickest(&m.travel, to);
    }

    pub fn bumpTime(s: Start, m: *const Map, target: Spot) i32 {
        return s.quickest(&m.bump, target);
    }

    fn quickest(s: Start, table: *const Table, to: Spot) i32 {
        const here = table[s.landing.spot.index()][to.index()];
        const onward: Spot = .{
            .surface = s.landing.spot.surface,
            .x = s.landing.spot.x + @divTrunc(s.vx * 9, 16),
        };
        var best = s.landing.delay + here + s.momentum(here, table[onward.index()][to.index()]);
        for (s.ledges) |maybe| if (maybe) |ledge| {
            best = @min(best, ledge.delay + table[ledge.spot.index()][to.index()] + 4);
        };
        return best;
    }

    /// The cost of getting up to speed, or of turning around first, given the
    /// times from here and from a little further along.
    fn momentum(s: Start, here: i32, onward: i32) i32 {
        if (here <= 2) return 0;
        const speed: i32 = @intCast(@abs(s.vx));
        const lead = @divTrunc(speed * 9, 28);
        if (speed > 6 and onward + lead > here + 4) return @divTrunc(speed * 5, 4);
        return @min(here, @divTrunc(@max(0, 28 - speed), 2));
    }
};
