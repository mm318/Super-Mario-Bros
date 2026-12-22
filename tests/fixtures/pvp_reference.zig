//! Frozen cartridge observations used by the regression tests.

pub const Initial = struct {
    x0: i32 = 100,
    x1: i32 = 108,
    y0: i32 = 96,
    y1: i32 = 96,
    big0: bool = true,
    big1: bool = true,
    duck0: bool = false,
    duck1: bool = false,
    vx0: i32 = 0,
    vx1: i32 = 0,
    vy0: i32 = 0,
    vy1: i32 = 0,
    inv: u16 = 0,
    cool: u8 = 0,
};

pub const Frame = struct { players: [2][8]i32, cooldown: u8 };

pub const Grid = struct { initial: Initial, before: Frame, after: Frame };

pub const grid = [_]Grid{
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 64,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 72,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 76,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 80,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 84,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 88,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 89,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 96,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 103,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 103, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 104,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 104, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 108,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 108, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 112,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 112, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 116,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 116, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 120,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 120, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 128,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 64,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 72,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 76,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 80,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 84,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 88,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 89,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 88, 89, -16, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 96,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 88, 96, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 103,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 88, 103, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 104,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 108,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 112,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 112, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 116,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 116, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 120,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 120, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 128,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 64,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 72,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 76,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 80,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 84,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 88,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 89,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 89, 89, -16, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 96,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 89, 96, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 103,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 89, 103, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 104,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 108,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 112,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 112, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 116,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 116, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 120,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 120, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 128,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 64,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 72,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 72, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 76,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 76, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 80,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 84,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 88,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 88, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 89,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 89, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 100, 89, -16, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 96,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 103,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 100, 103, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 104,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 108,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 112,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 116,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 120,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 128,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 128, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 128, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 64,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 72,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 72, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 76,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 76, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 80,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 84,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 88,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 88, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 89,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 89, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 111, 89, 16, 5, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 96,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 111, 96, 16, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 103,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 111, 103, 16, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 104,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 108,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 112,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 116,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 120,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 128,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 64,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 72,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 72, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 76,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 76, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 80,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 84,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 88,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 88, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 89,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 89, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 112, 89, 16, 5, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 96,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 112, 96, 16, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 103,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 112, 103, 16, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 104,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 108,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 112,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 116,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 120,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 128,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 64,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 72,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 72, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 76,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 76, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 80,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 84,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 88,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 88, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 89,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 89, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 96,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 103,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 104,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 108,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 112,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 116,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 120,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 128,
            .big0 = false,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 103, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 104, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 108, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 112, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 116, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 120, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 88, 89, -16, 5, 0, 1, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 88, 96, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 88, 103, -16, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 120, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 89, 89, -16, 5, 0, 1, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 89, 96, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 89, 103, -16, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 120, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 72, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 76, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 88, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 89, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 100, 89, -16, 5, 0, 1, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 100, 103, -16, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 120, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 128, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 128, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 72, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 76, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 88, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 89, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
                .{ 111, 89, 16, 5, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
                .{ 111, 96, 16, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
                .{ 111, 103, 16, 5, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 120, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 120, 0, 0, 0, 2, 0, 4 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 72, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 76, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 88, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 89, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
                .{ 112, 89, 16, 5, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
                .{ 112, 96, 16, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
                .{ 112, 103, 16, 5, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 120, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 120, 0, 0, 0, 2, 0, 4 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 72, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 76, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 88, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 89, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 120, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 120, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 103, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 104, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 108, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 112, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 116, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 120, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 128, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 88, 89, -16, 5, 0, 1, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 88, 96, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 88, 103, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 108, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 112, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 116, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 120, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 128, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 89, 89, -16, 5, 0, 1, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 89, 96, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 89, 103, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 108, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 112, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 116, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 120, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 128, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 64, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 72, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 76, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 80, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 84, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 88, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 89, 0, 5, 0, 2, 1, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 100, 89, -16, 5, 0, 1, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 96, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 32, 5, 0, 2, 0, 0 },
                .{ 100, 103, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 108, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 128, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 128, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 64, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 72, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 76, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 80, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 84, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 88, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 89, 0, 5, 0, 2, 1, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
                .{ 111, 89, 16, 5, 0, 2, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 96, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
                .{ 111, 96, 16, 5, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
                .{ 111, 103, 16, 5, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 108, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 64, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 72, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 76, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 80, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 84, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 88, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 89, 0, 5, 0, 2, 1, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
                .{ 112, 89, 16, 5, 0, 2, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 96, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
                .{ 112, 96, 16, 5, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
                .{ 112, 103, 16, 5, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 108, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 64,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 64, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 72,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 72, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 76,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 76, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 80,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 80, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 84,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 84, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 88,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 88, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 89,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 89, 0, 5, 0, 2, 1, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 96,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 96, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 103,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 104,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 108,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 112,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 116,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 120,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 128,
            .big0 = false,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 103, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 104, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 108, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 112, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 116, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 120, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 72, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 76, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 80, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 88, 89, -32, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 88, 96, -32, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 88, 103, -32, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 108, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 112, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 116, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 120, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 72, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 76, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 80, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 89, 89, -32, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 89, 96, -32, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 89, 103, -32, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 108, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 112, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 116, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 120, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 72, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 72, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 76, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 76, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 80, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 88, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 89, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 100, 89, -32, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 100, 103, -32, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 128, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 128, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 72, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 72, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 76, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 76, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 80, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 88, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 89, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 111, 89, 32, 5, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 111, 96, 32, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 111, 103, 32, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 72, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 72, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 76, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 76, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 80, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 88, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 89, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 112, 89, 32, 5, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 112, 96, 32, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 112, 103, 32, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 72, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 76, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 88, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 89, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 103, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 104, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 108, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 112, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 116, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 120, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 72, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 76, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 80, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 88, 89, -16, 5, 0, 1, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 88, 96, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 88, 103, -16, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 120, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 72, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 76, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 80, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 89, 89, -16, 5, 0, 1, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 89, 96, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 89, 103, -16, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 120, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 72, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 72, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 76, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 76, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 80, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 88, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 89, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 100, 89, -16, 5, 0, 1, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 100, 103, -16, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 120, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 128, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 128, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 72, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 72, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 76, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 76, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 80, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 88, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 89, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 111, 89, 16, 5, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 111, 96, 16, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 111, 103, 16, 5, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 120, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 120, 0, 0, 0, 2, 0, 4 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 72, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 72, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 76, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 76, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 80, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 88, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 89, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 112, 89, 16, 5, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 112, 96, 16, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 112, 103, 16, 5, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 120, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 120, 0, 0, 0, 2, 0, 4 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 72, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 76, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 88, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 89, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 120, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 120, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 103, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 104, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 108, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 112, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 116, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 120, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 87, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 87, 128, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 72, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 76, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 80, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 87, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 88, 89, -16, 5, 0, 1, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 88, 96, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 88, 103, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 88, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 108, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 112, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 116, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 120, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 88, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 88, 128, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 72, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 76, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 80, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 88, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 89, 89, -16, 5, 0, 1, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 89, 96, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 89, 103, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 89, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 108, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 112, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 116, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 120, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 89, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 89, 128, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 64, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 100, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 72, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 72, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 76, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 76, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 80, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 80, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 84, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 88, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 101, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 89, 0, 5, 0, 2, 1, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 100, 89, -16, 5, 0, 1, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 96, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 0, 0 },
                .{ 100, 103, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 0, 0 },
                .{ 100, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 128, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 100, 128, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 64, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 111, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 72, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 72, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 76, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 76, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 80, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 80, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 84, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 88, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 112, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 89, 0, 5, 0, 2, 1, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 111, 89, 16, 5, 0, 2, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 96, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 111, 96, 16, 5, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 111, 103, 16, 5, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 111, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 111, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 64, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 112, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 72, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 72, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 76, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 76, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 80, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 80, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 84, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 88, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 0, 0 },
                .{ 113, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 89, 0, 5, 0, 2, 1, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 112, 89, 16, 5, 0, 2, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 96, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 112, 96, 16, 5, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
                .{ 112, 103, 16, 5, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 0, 0 },
                .{ 112, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 112, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 64, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 72, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 76, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 80, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 84, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 88, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 89, 0, 5, 0, 2, 1, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 96, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 0, 0 }, .{ 113, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = false,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 0, 0 },
                .{ 113, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 103, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 104, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 108, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 112, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 116, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 120, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 87, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 87, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 88, 89, -32, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 88, 96, -32, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 88, 103, -32, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 88, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 88, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 112, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 116, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 120, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 88, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 88, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 89, 89, -32, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 89, 96, -32, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 89, 103, -32, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 89, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 89, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 112, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 116, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 120, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 100, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 72, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 100, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 76, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 100, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 100, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 101, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 88, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 101, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 89, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 100, 89, -32, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 100, 96, -32, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 100, 103, -32, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 100, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 100, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 128, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 128, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 111, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 72, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 111, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 76, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 111, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 111, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 112, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 88, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 112, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 89, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 111, 89, 32, 5, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 111, 96, 32, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 111, 103, 32, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 111, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 111, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 112, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 72, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 112, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 76, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 112, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 112, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 113, 84, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 88, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 113, 88, 0, -48, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 89, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 112, 89, 32, 5, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 112, 96, 32, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 112, 103, 32, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 112, 104, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 112, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 64,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 72,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 72, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 72, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 76,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 76, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 76, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 80,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 84,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 88,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 88, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 88, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 89,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 89, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 89, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 96,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 103,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 103, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 104,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 104, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 108,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 112,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 116,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 120,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 128,
            .big0 = true,
            .big1 = false,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 103, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 104, 0, 5, 0, 2, 0, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 108, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 112, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 116, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 120, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 87, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 88, 89, -16, 5, 0, 1, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 88, 96, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 88, 103, -16, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 88, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 88, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 88, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 88, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 88, 120, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 88, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 89, 89, -16, 5, 0, 1, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 89, 96, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 89, 103, -16, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 89, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 89, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 89, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 89, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 89, 120, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 128, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 100, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 72, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 100, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 76, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 100, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 100, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 100, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 88, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 101, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 89, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 100, 89, -16, 5, 0, 1, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 100, 96, -16, 5, 0, 1, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 100, 103, -16, 5, 0, 1, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 100, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 100, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 100, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 100, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 120, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 100, 120, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 128, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 128, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 111, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 72, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 111, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 76, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 111, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 111, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 111, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 88, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 112, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 89, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 111, 89, 16, 5, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 111, 96, 16, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 111, 103, 16, 5, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 111, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 111, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 111, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 111, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 120, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 111, 120, 0, 0, 0, 2, 0, 4 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 112, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 72, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 112, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 76, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 112, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 112, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 112, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 88, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 113, 88, 0, -48, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 89, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 112, 89, 16, 5, 0, 2, 0, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 112, 96, 16, 5, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 112, 103, 16, 5, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 112, 104, 0, 0, 0, 2, 0, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 112, 108, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 112, 112, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 112, 116, 0, 0, 0, 2, 0, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 120, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 112, 120, 0, 0, 0, 2, 0, 4 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 64, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 64, 0, 5, 0, 2, 0, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 72, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 72, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 76, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 76, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 80, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 80, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 84, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 84, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 88, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 88, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 89, 0, 5, 0, 2, 0, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 89, 0, 5, 0, 2, 0, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 96, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 96, 0, 5, 0, 2, 0, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 103, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 104, 0, 5, 0, 2, 0, 8 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 108, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 112, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 116, 0, 5, 0, 2, 0, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 120, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 120, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = false,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 128, 0, 5, 0, 2, 0, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 103, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 104, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 108, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 112, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 116, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 120, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 87,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 87, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 87, 128, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 87, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 87, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 88, 89, -16, 5, 0, 1, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 88, 96, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 88, 103, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 88, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 88, 108, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 112, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 116, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 120, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 88,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 88, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 88, 128, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 88, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 88, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 89, 89, -16, 5, 0, 1, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 89, 96, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 89, 103, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 89, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 89, 108, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 112, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 116, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 120, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 89,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 89, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 89, 128, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 64, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 100, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 72, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 100, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 76, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 100, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 80, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 100, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 84, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 101, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 88, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 101, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 89, 0, 5, 0, 2, 1, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 100, 89, -16, 5, 0, 1, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 96, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 16, 5, 0, 2, 1, 0 },
                .{ 100, 103, -16, 5, 0, 1, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 100, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 101, 96, 0, -48, 0, 1, 1, 0 },
                .{ 100, 108, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 120, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 100,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 128, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 100, 128, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 64, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 111, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 72, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 111, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 76, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 111, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 80, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 111, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 84, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 112, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 88, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 112, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 89, 0, 5, 0, 2, 1, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 111, 89, 16, 5, 0, 2, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 96, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 111, 96, 16, 5, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 111, 103, 16, 5, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 111, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 111, 108, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 111,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 111, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 64, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 112, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 72, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 112, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 76, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 112, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 80, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 112, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 84, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 113, 84, 0, -48, 0, 2, 1, 3 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 88, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 0, 0, 1, 1, 0 },
                .{ 113, 88, 0, -48, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 89, 0, 5, 0, 2, 1, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 112, 89, 16, 5, 0, 2, 1, 8 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 96, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 112, 96, 16, 5, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, -16, 5, 0, 1, 1, 0 },
                .{ 112, 103, 16, 5, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 112, 104, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 99, 96, 0, -48, 0, 1, 1, 0 },
                .{ 112, 108, 0, 0, 0, 2, 1, 0 },
            },
            .cooldown = 12,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 112,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 112, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 64,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 64, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 64, 0, 5, 0, 2, 1, 4 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 72,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 72, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 72, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 76,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 76, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 76, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 80,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 80, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 80, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 84,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 84, 0, 5, 0, 2, 1, 3 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 84, 0, 5, 0, 2, 1, 3 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 88,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 88, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 88, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 89,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 89, 0, 5, 0, 2, 1, 8 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 89, 0, 5, 0, 2, 1, 8 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 96,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 96, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{ .{ 100, 96, 0, 5, 0, 1, 1, 0 }, .{ 113, 96, 0, 5, 0, 2, 1, 0 } },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 103,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 103, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 104,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 104, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 108,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 108, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 112,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 112, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 116,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 116, 0, 5, 0, 2, 1, 0 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 120,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 120, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
    .{
        .initial = .{
            .x1 = 113,
            .y1 = 128,
            .big0 = true,
            .big1 = true,
            .duck0 = true,
            .duck1 = true,
        },
        .before = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
        .after = .{
            .players = .{
                .{ 100, 96, 0, 5, 0, 1, 1, 0 },
                .{ 113, 128, 0, 5, 0, 2, 1, 4 },
            },
            .cooldown = 0,
        },
    },
};

pub const Trace = struct { initial: Initial, frames: [40]Frame };

pub const traces = [_]Trace{
    .{
        .initial = .{ .x0 = 64, .x1 = 76, .y0 = 128, .y1 = 128 },
        .frames = .{
            .{
                .players = .{
                    .{ 64, 128, -16, 5, 0, 1, 0, 4 },
                    .{ 76, 128, 16, 5, 0, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 63, 128, -15, 5, 0, 1, 0, 4 },
                    .{ 76, 128, 15, 5, 0, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 62, 128, -14, 5, 0, 1, 0, 4 },
                    .{ 77, 128, 14, 5, 0, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 61, 128, -13, 5, 0, 1, 0, 4 },
                    .{ 78, 128, 13, 5, 0, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 60, 128, -12, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 12, 5, 0, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 59, 128, -11, 5, 0, 1, 0, 4 },
                    .{ 80, 128, 11, 5, 0, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 59, 128, -10, 5, 0, 1, 0, 4 },
                    .{ 80, 128, 10, 5, 0, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 58, 128, -9, 5, 0, 1, 0, 4 },
                    .{ 81, 128, 9, 5, 0, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 58, 128, -8, 5, 0, 1, 0, 4 },
                    .{ 81, 128, 8, 5, 0, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 57, 128, -7, 5, 0, 1, 0, 4 },
                    .{ 82, 128, 7, 5, 0, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 57, 128, -6, 5, 0, 1, 0, 4 },
                    .{ 82, 128, 6, 5, 0, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 57, 128, -5, 5, 0, 1, 0, 4 },
                    .{ 82, 128, 5, 5, 0, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 56, 128, -4, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 4, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, -3, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 3, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, -2, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 2, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, -1, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 1, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
        },
    },
    .{
        .initial = .{ .x0 = 64, .x1 = 76, .y0 = 128, .y1 = 128, .big0 = false },
        .frames = .{
            .{
                .players = .{
                    .{ 64, 128, -32, 5, 0, 1, 0, 4 },
                    .{ 76, 128, 16, 5, 0, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 62, 128, -31, 5, 0, 1, 0, 4 },
                    .{ 76, 128, 15, 5, 0, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 60, 128, -30, 5, 0, 1, 0, 4 },
                    .{ 77, 128, 14, 5, 0, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 58, 128, -29, 5, 0, 1, 0, 4 },
                    .{ 78, 128, 13, 5, 0, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 56, 128, -28, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 12, 5, 0, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 54, 128, -27, 5, 0, 1, 0, 4 },
                    .{ 80, 128, 11, 5, 0, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 53, 128, -26, 5, 0, 1, 0, 4 },
                    .{ 80, 128, 10, 5, 0, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 51, 128, -25, 5, 0, 1, 0, 4 },
                    .{ 81, 128, 9, 5, 0, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 50, 128, -24, 5, 0, 1, 0, 4 },
                    .{ 81, 128, 8, 5, 0, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 48, 128, -23, 5, 0, 1, 0, 4 },
                    .{ 82, 128, 7, 5, 0, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 47, 128, -22, 5, 0, 1, 0, 4 },
                    .{ 82, 128, 6, 5, 0, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 46, 128, -21, 5, 0, 1, 0, 4 },
                    .{ 82, 128, 5, 5, 0, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 44, 128, -20, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 4, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 43, 128, -19, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 3, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 42, 128, -18, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 2, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 41, 128, -17, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 1, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 40, 128, -16, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 39, 128, -15, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 38, 128, -14, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 37, 128, -13, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 37, 128, -12, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 36, 128, -11, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 35, 128, -10, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 35, 128, -9, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 34, 128, -8, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 34, 128, -7, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, -6, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, -5, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, -4, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, -3, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, -2, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, -1, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
        },
    },
    .{
        .initial = .{ .x0 = 64, .x1 = 76, .y0 = 128, .y1 = 128, .big1 = false },
        .frames = .{
            .{
                .players = .{
                    .{ 64, 128, -16, 5, 0, 1, 0, 4 },
                    .{ 76, 128, 32, 5, 0, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 63, 128, -15, 5, 0, 1, 0, 4 },
                    .{ 77, 128, 31, 5, 0, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 62, 128, -14, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 30, 5, 0, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 61, 128, -13, 5, 0, 1, 0, 4 },
                    .{ 81, 128, 29, 5, 0, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 60, 128, -12, 5, 0, 1, 0, 4 },
                    .{ 83, 128, 28, 5, 0, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 59, 128, -11, 5, 0, 1, 0, 4 },
                    .{ 85, 128, 27, 5, 0, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 59, 128, -10, 5, 0, 1, 0, 4 },
                    .{ 86, 128, 26, 5, 0, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 58, 128, -9, 5, 0, 1, 0, 4 },
                    .{ 88, 128, 25, 5, 0, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 58, 128, -8, 5, 0, 1, 0, 4 },
                    .{ 89, 128, 24, 5, 0, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 57, 128, -7, 5, 0, 1, 0, 4 },
                    .{ 91, 128, 23, 5, 0, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 57, 128, -6, 5, 0, 1, 0, 4 },
                    .{ 92, 128, 22, 5, 0, 2, 0, 0 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 57, 128, -5, 5, 0, 1, 0, 4 },
                    .{ 93, 128, 22, 10, 0, 2, 0, 0 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 56, 128, -4, 5, 0, 1, 0, 4 },
                    .{ 95, 128, 22, 15, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, -3, 5, 0, 1, 0, 4 },
                    .{ 96, 129, 22, 20, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, -2, 5, 0, 1, 0, 4 },
                    .{ 98, 131, 22, 25, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, -1, 5, 0, 1, 0, 4 },
                    .{ 99, 132, 22, 30, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 100, 134, 22, 35, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 102, 136, 22, 40, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 103, 139, 22, 45, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 104, 142, 22, 50, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 106, 145, 22, 55, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 107, 148, 22, 60, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 109, 152, 22, 65, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 110, 156, 22, 65, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 111, 160, 22, 65, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 113, 164, 22, 65, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 114, 168, 22, 65, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 115, 172, 22, 65, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 117, 176, 22, 65, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 118, 176, 21, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 119, 176, 20, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 121, 176, 19, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 122, 176, 18, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 123, 176, 17, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 124, 176, 16, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 125, 176, 15, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 126, 176, 14, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 126, 176, 13, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 127, 176, 12, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 128, 176, 11, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
        },
    },
    .{
        .initial = .{ .x0 = 76, .x1 = 64, .y0 = 128, .y1 = 128 },
        .frames = .{
            .{
                .players = .{
                    .{ 76, 128, 16, 5, 0, 2, 0, 4 },
                    .{ 64, 128, -16, 5, 0, 1, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 76, 128, 15, 5, 0, 2, 0, 4 },
                    .{ 63, 128, -15, 5, 0, 1, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 77, 128, 14, 5, 0, 2, 0, 4 },
                    .{ 62, 128, -14, 5, 0, 1, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 78, 128, 13, 5, 0, 2, 0, 4 },
                    .{ 61, 128, -13, 5, 0, 1, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 79, 128, 12, 5, 0, 2, 0, 4 },
                    .{ 60, 128, -12, 5, 0, 1, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 80, 128, 11, 5, 0, 2, 0, 4 },
                    .{ 59, 128, -11, 5, 0, 1, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 80, 128, 10, 5, 0, 2, 0, 4 },
                    .{ 59, 128, -10, 5, 0, 1, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 81, 128, 9, 5, 0, 2, 0, 4 },
                    .{ 58, 128, -9, 5, 0, 1, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 81, 128, 8, 5, 0, 2, 0, 4 },
                    .{ 58, 128, -8, 5, 0, 1, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 82, 128, 7, 5, 0, 2, 0, 4 },
                    .{ 57, 128, -7, 5, 0, 1, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 82, 128, 6, 5, 0, 2, 0, 4 },
                    .{ 57, 128, -6, 5, 0, 1, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 82, 128, 5, 5, 0, 2, 0, 4 },
                    .{ 57, 128, -5, 5, 0, 1, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 83, 128, 4, 5, 0, 2, 0, 4 },
                    .{ 56, 128, -4, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 3, 5, 0, 2, 0, 4 },
                    .{ 56, 128, -3, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 2, 5, 0, 2, 0, 4 },
                    .{ 56, 128, -2, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 1, 5, 0, 2, 0, 4 },
                    .{ 56, 128, -1, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 83, 128, 0, 5, 0, 2, 0, 4 },
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
        },
    },
    .{
        .initial = .{ .x0 = 64, .x1 = 72, .y0 = 112, .y1 = 128 },
        .frames = .{
            .{
                .players = .{
                    .{ 63, 112, 0, -48, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 63, 109, 0, -43, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 11, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, -38, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 10, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 9, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 8, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 7, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 6, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 5, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 4, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 3, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 2, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 1, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 10, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 107, 0, -48, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 62, 104, 0, -43, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 11, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 10, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 9, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 8, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 7, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 6, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 5, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 4, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 3, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 2, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 10, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 1, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 62, 107, 0, 15, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 61, 108, 0, -48, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 61, 105, 0, -43, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 11, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 10, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 9, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 8, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 7, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 6, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 5, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 4, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 3, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 2, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 10, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 1, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 61, 107, 0, 15, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 60, 108, 0, -48, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
        },
    },
    .{
        .initial = .{ .x0 = 72, .x1 = 64, .y0 = 128, .y1 = 112 },
        .frames = .{
            .{
                .players = .{
                    .{ 72, 128, 0, 0, 12, 1, 0, 4 },
                    .{ 63, 112, 0, -48, 0, 2, 0, 0 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 11, 1, 0, 4 },
                    .{ 63, 109, 0, -43, 0, 2, 0, 0 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 10, 1, 0, 4 },
                    .{ 63, 106, 0, -38, 0, 2, 0, 8 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 9, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 8, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 7, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 6, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 5, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 4, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 3, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 2, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 1, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 63, 106, 0, 10, 0, 2, 0, 8 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 0, 12, 1, 0, 4 },
                    .{ 62, 107, 0, -48, 0, 2, 0, 0 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 11, 1, 0, 4 },
                    .{ 62, 104, 0, -43, 0, 2, 0, 8 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 10, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 9, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 8, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 7, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 6, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 5, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 4, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 3, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 2, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 1, 1, 0, 4 },
                    .{ 62, 106, 0, 10, 0, 2, 0, 8 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 62, 107, 0, 15, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 0, 12, 1, 0, 4 },
                    .{ 61, 108, 0, -48, 0, 2, 0, 0 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 11, 1, 0, 4 },
                    .{ 61, 105, 0, -43, 0, 2, 0, 8 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 10, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 9, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 8, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 7, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 6, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 5, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 4, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 3, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 2, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 1, 1, 0, 4 },
                    .{ 61, 106, 0, 10, 0, 2, 0, 8 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 61, 107, 0, 15, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 0, 12, 1, 0, 4 },
                    .{ 60, 108, 0, -48, 0, 2, 0, 0 },
                },
                .cooldown = 12,
            },
        },
    },
    .{
        .initial = .{ .x0 = 64, .x1 = 72, .y0 = 112, .y1 = 128, .vy0 = -64 },
        .frames = .{
            .{
                .players = .{
                    .{ 63, 108, 0, -59, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 63, 104, 0, -54, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 11, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 10, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 9, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 8, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 7, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 6, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 5, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 4, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 3, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 2, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 1, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, -48, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 11, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 10, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 9, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 8, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 7, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 6, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 5, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 4, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 3, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 2, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 62, 106, 0, 10, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 1, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 62, 107, 0, 15, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 61, 108, 0, -48, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 61, 105, 0, -43, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 11, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 10, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 9, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 8, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 7, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 6, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 5, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 4, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 3, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 2, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 61, 106, 0, 10, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 1, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 61, 107, 0, 15, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 60, 108, 0, -48, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
        },
    },
    .{
        .initial = .{ .x0 = 72, .x1 = 64, .y0 = 128, .y1 = 112, .vy1 = -64 },
        .frames = .{
            .{
                .players = .{
                    .{ 72, 128, 0, 0, 12, 1, 0, 4 },
                    .{ 63, 108, 0, -59, 0, 2, 0, 0 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 11, 1, 0, 4 },
                    .{ 63, 104, 0, -54, 0, 2, 0, 8 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 10, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 9, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 8, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 7, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 6, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 5, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 4, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 3, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 2, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 1, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 63, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 0, 12, 1, 0, 4 },
                    .{ 62, 106, 0, -48, 0, 2, 0, 8 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 11, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 10, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 9, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 8, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 7, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 6, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 5, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 4, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 3, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 2, 1, 0, 4 },
                    .{ 62, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 1, 1, 0, 4 },
                    .{ 62, 106, 0, 10, 0, 2, 0, 8 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 62, 107, 0, 15, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 0, 12, 1, 0, 4 },
                    .{ 61, 108, 0, -48, 0, 2, 0, 0 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 11, 1, 0, 4 },
                    .{ 61, 105, 0, -43, 0, 2, 0, 8 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 10, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 9, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 8, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 7, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 6, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 5, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 4, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 3, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 2, 1, 0, 4 },
                    .{ 61, 106, 0, 5, 0, 2, 0, 8 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 1, 1, 0, 4 },
                    .{ 61, 106, 0, 10, 0, 2, 0, 8 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 61, 107, 0, 15, 0, 2, 0, 0 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 72, 128, 0, 0, 12, 1, 0, 4 },
                    .{ 60, 108, 0, -48, 0, 2, 0, 0 },
                },
                .cooldown = 12,
            },
        },
    },
    .{
        .initial = .{ .x0 = 250, .x1 = 2, .y0 = 176, .y1 = 176 },
        .frames = .{
            .{
                .players = .{
                    .{ 250, 176, -16, 5, 0, 1, 0, 4 },
                    .{ 2, 176, 16, 5, 0, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 249, 176, -15, 5, 0, 1, 0, 4 },
                    .{ 2, 176, 15, 5, 0, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 248, 176, -14, 5, 0, 1, 0, 4 },
                    .{ 3, 176, 14, 5, 0, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 247, 176, -13, 5, 0, 1, 0, 4 },
                    .{ 4, 176, 13, 5, 0, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 246, 176, -12, 5, 0, 1, 0, 4 },
                    .{ 5, 176, 12, 5, 0, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 245, 176, -11, 5, 0, 1, 0, 4 },
                    .{ 6, 176, 11, 5, 0, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 245, 176, -10, 5, 0, 1, 0, 4 },
                    .{ 6, 176, 10, 5, 0, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 244, 176, -9, 5, 0, 1, 0, 4 },
                    .{ 7, 176, 9, 5, 0, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 244, 176, -8, 5, 0, 1, 0, 4 },
                    .{ 7, 176, 8, 5, 0, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 243, 176, -7, 5, 0, 1, 0, 4 },
                    .{ 8, 176, 7, 5, 0, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 243, 176, -6, 5, 0, 1, 0, 4 },
                    .{ 8, 176, 6, 5, 0, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 243, 176, -5, 5, 0, 1, 0, 4 },
                    .{ 8, 176, 5, 5, 0, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 242, 176, -4, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 4, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, -3, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 3, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, -2, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 2, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, -1, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 1, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                    .{ 9, 176, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
        },
    },
    .{
        .initial = .{ .x0 = 2, .x1 = 250, .y0 = 176, .y1 = 176, .big0 = false },
        .frames = .{
            .{
                .players = .{
                    .{ 2, 176, 32, 5, 0, 2, 0, 4 },
                    .{ 250, 176, -16, 5, 0, 1, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 3, 176, 31, 5, 0, 2, 0, 4 },
                    .{ 249, 176, -15, 5, 0, 1, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 5, 176, 30, 5, 0, 2, 0, 4 },
                    .{ 248, 176, -14, 5, 0, 1, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 7, 176, 29, 5, 0, 2, 0, 4 },
                    .{ 247, 176, -13, 5, 0, 1, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 9, 176, 28, 5, 0, 2, 0, 4 },
                    .{ 246, 176, -12, 5, 0, 1, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 11, 176, 27, 5, 0, 2, 0, 4 },
                    .{ 245, 176, -11, 5, 0, 1, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 12, 176, 26, 5, 0, 2, 0, 4 },
                    .{ 245, 176, -10, 5, 0, 1, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 14, 176, 25, 5, 0, 2, 0, 4 },
                    .{ 244, 176, -9, 5, 0, 1, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 15, 176, 24, 5, 0, 2, 0, 4 },
                    .{ 244, 176, -8, 5, 0, 1, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 17, 176, 23, 5, 0, 2, 0, 4 },
                    .{ 243, 176, -7, 5, 0, 1, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 18, 176, 22, 5, 0, 2, 0, 4 },
                    .{ 243, 176, -6, 5, 0, 1, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 19, 176, 21, 5, 0, 2, 0, 4 },
                    .{ 243, 176, -5, 5, 0, 1, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 21, 176, 20, 5, 0, 2, 0, 4 },
                    .{ 242, 176, -4, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 22, 176, 19, 5, 0, 2, 0, 4 },
                    .{ 242, 176, -3, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 23, 176, 18, 5, 0, 2, 0, 4 },
                    .{ 242, 176, -2, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 24, 176, 17, 5, 0, 2, 0, 4 },
                    .{ 242, 176, -1, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 25, 176, 16, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 26, 176, 15, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 27, 176, 14, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 28, 176, 13, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 28, 176, 12, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 29, 176, 11, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 30, 176, 10, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 30, 176, 9, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 31, 176, 8, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 31, 176, 7, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 32, 176, 6, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 32, 176, 5, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 32, 176, 4, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 32, 176, 3, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 32, 176, 2, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 176, 1, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 176, 0, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 176, 0, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 176, 0, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 176, 0, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 176, 0, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 176, 0, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 176, 0, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 33, 176, 0, 5, 0, 2, 0, 4 },
                    .{ 242, 176, 0, 5, 0, 1, 0, 4 },
                },
                .cooldown = 0,
            },
        },
    },
    .{
        .initial = .{ .x0 = 64, .x1 = 72, .y0 = 128, .y1 = 128, .inv = 120 },
        .frames = .{
            .{
                .players = .{
                    .{ 64, 128, -16, 5, 0, 1, 0, 4 },
                    .{ 72, 128, 16, 5, 0, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 63, 128, -15, 5, 0, 1, 0, 4 },
                    .{ 72, 128, 15, 5, 0, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 62, 128, -14, 5, 0, 1, 0, 4 },
                    .{ 73, 128, 14, 5, 0, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 61, 128, -13, 5, 0, 1, 0, 4 },
                    .{ 74, 128, 13, 5, 0, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 60, 128, -12, 5, 0, 1, 0, 4 },
                    .{ 75, 128, 12, 5, 0, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 59, 128, -11, 5, 0, 1, 0, 4 },
                    .{ 76, 128, 11, 5, 0, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 59, 128, -10, 5, 0, 1, 0, 4 },
                    .{ 76, 128, 10, 5, 0, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 58, 128, -9, 5, 0, 1, 0, 4 },
                    .{ 77, 128, 9, 5, 0, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 58, 128, -8, 5, 0, 1, 0, 4 },
                    .{ 77, 128, 8, 5, 0, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 57, 128, -7, 5, 0, 1, 0, 4 },
                    .{ 78, 128, 7, 5, 0, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 57, 128, -6, 5, 0, 1, 0, 4 },
                    .{ 78, 128, 6, 5, 0, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 57, 128, -5, 5, 0, 1, 0, 4 },
                    .{ 78, 128, 5, 5, 0, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 56, 128, -4, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 4, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, -3, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 3, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, -2, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 2, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, -1, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 1, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
        },
    },
    .{
        .initial = .{ .x0 = 64, .x1 = 72, .y0 = 128, .y1 = 128, .cool = 4 },
        .frames = .{
            .{
                .players = .{
                    .{ 64, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 64, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 64, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 64, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 64, 128, -16, 5, 0, 1, 0, 4 },
                    .{ 72, 128, 16, 5, 0, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 63, 128, -15, 5, 0, 1, 0, 4 },
                    .{ 72, 128, 15, 5, 0, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 62, 128, -14, 5, 0, 1, 0, 4 },
                    .{ 73, 128, 14, 5, 0, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 61, 128, -13, 5, 0, 1, 0, 4 },
                    .{ 74, 128, 13, 5, 0, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 60, 128, -12, 5, 0, 1, 0, 4 },
                    .{ 75, 128, 12, 5, 0, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 59, 128, -11, 5, 0, 1, 0, 4 },
                    .{ 76, 128, 11, 5, 0, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 59, 128, -10, 5, 0, 1, 0, 4 },
                    .{ 76, 128, 10, 5, 0, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 58, 128, -9, 5, 0, 1, 0, 4 },
                    .{ 77, 128, 9, 5, 0, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 58, 128, -8, 5, 0, 1, 0, 4 },
                    .{ 77, 128, 8, 5, 0, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 57, 128, -7, 5, 0, 1, 0, 4 },
                    .{ 78, 128, 7, 5, 0, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 57, 128, -6, 5, 0, 1, 0, 4 },
                    .{ 78, 128, 6, 5, 0, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 57, 128, -5, 5, 0, 1, 0, 4 },
                    .{ 78, 128, 5, 5, 0, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 56, 128, -4, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 4, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, -3, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 3, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, -2, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 2, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, -1, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 1, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 56, 128, 0, 5, 0, 1, 0, 4 },
                    .{ 79, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
        },
    },
    .{
        .initial = .{ .x0 = 64, .x1 = 72, .y0 = 112, .y1 = 128, .big0 = false },
        .frames = .{
            .{
                .players = .{
                    .{ 63, 112, 0, -48, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 63, 109, 0, -43, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 11, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, -38, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 10, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 63, 103, 0, -33, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 9, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 63, 101, 0, -28, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 8, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 63, 100, 0, -23, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 7, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 63, 98, 0, -18, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 6, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 63, 97, 0, -13, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 5, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 63, 96, 0, -8, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 4, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 63, 96, 0, -3, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 3, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 63, 96, 0, 2, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 2, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 63, 96, 0, 7, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 1, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 63, 96, 0, 12, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 63, 97, 0, 17, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 63, 98, 0, 22, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 63, 99, 0, 27, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 63, 101, 0, 32, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 103, 0, -48, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 62, 100, 0, -43, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 11, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 62, 97, 0, -38, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 10, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 62, 95, 0, -33, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 9, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 8, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 7, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 6, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 5, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 4, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 3, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 2, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 1, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 10, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 95, 0, 15, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 96, 0, 20, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 97, 0, 25, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 99, 0, 30, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 101, 0, 35, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 61, 103, 0, -48, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 61, 100, 0, -43, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 11, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 61, 97, 0, -38, 0, 1, 0, 0 },
                    .{ 72, 128, 0, 5, 10, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 61, 95, 0, -33, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 9, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 61, 94, 0, 5, 0, 1, 0, 8 },
                    .{ 72, 128, 0, 5, 8, 2, 0, 4 },
                },
                .cooldown = 8,
            },
        },
    },
    .{
        .initial = .{ .x0 = 64, .x1 = 72, .y0 = 112, .y1 = 128, .duck0 = true },
        .frames = .{
            .{
                .players = .{
                    .{ 63, 112, 0, -48, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 63, 109, 0, -43, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 11, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 63, 106, 0, -38, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 10, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 63, 103, 0, -33, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 9, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 63, 101, 0, -28, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 8, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 63, 100, 0, -23, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 7, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 63, 98, 0, -18, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 6, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 63, 97, 0, -13, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 5, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 63, 96, 0, -8, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 4, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 63, 96, 0, -3, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 3, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 63, 96, 0, 2, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 2, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 63, 96, 0, 7, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 1, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 63, 96, 0, 12, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 63, 97, 0, 17, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 63, 98, 0, 22, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 63, 99, 0, 27, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 63, 101, 0, 32, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 103, 0, -48, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 62, 100, 0, -43, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 11, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 62, 97, 0, -38, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 10, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 62, 95, 0, -33, 0, 1, 1, 8 },
                    .{ 72, 128, 0, 5, 9, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 1, 8 },
                    .{ 72, 128, 0, 5, 8, 2, 0, 4 },
                },
                .cooldown = 8,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 1, 8 },
                    .{ 72, 128, 0, 5, 7, 2, 0, 4 },
                },
                .cooldown = 7,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 1, 8 },
                    .{ 72, 128, 0, 5, 6, 2, 0, 4 },
                },
                .cooldown = 6,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 1, 8 },
                    .{ 72, 128, 0, 5, 5, 2, 0, 4 },
                },
                .cooldown = 5,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 1, 8 },
                    .{ 72, 128, 0, 5, 4, 2, 0, 4 },
                },
                .cooldown = 4,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 1, 8 },
                    .{ 72, 128, 0, 5, 3, 2, 0, 4 },
                },
                .cooldown = 3,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 1, 8 },
                    .{ 72, 128, 0, 5, 2, 2, 0, 4 },
                },
                .cooldown = 2,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 5, 0, 1, 1, 8 },
                    .{ 72, 128, 0, 5, 1, 2, 0, 4 },
                },
                .cooldown = 1,
            },
            .{
                .players = .{
                    .{ 62, 94, 0, 10, 0, 1, 1, 8 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 95, 0, 15, 0, 1, 1, 8 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 96, 0, 20, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 97, 0, 25, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 99, 0, 30, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 62, 101, 0, 35, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 0, 2, 0, 4 },
                },
                .cooldown = 0,
            },
            .{
                .players = .{
                    .{ 61, 103, 0, -48, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 0, 12, 2, 0, 4 },
                },
                .cooldown = 12,
            },
            .{
                .players = .{
                    .{ 61, 100, 0, -43, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 11, 2, 0, 4 },
                },
                .cooldown = 11,
            },
            .{
                .players = .{
                    .{ 61, 97, 0, -38, 0, 1, 1, 0 },
                    .{ 72, 128, 0, 5, 10, 2, 0, 4 },
                },
                .cooldown = 10,
            },
            .{
                .players = .{
                    .{ 61, 95, 0, -33, 0, 1, 1, 8 },
                    .{ 72, 128, 0, 5, 9, 2, 0, 4 },
                },
                .cooldown = 9,
            },
            .{
                .players = .{
                    .{ 61, 94, 0, 5, 0, 1, 1, 8 },
                    .{ 72, 128, 0, 5, 8, 2, 0, 4 },
                },
                .cooldown = 8,
            },
        },
    },
};
