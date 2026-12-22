//! Image ids into the `game.bin` image table, grouped by what they draw.
//! Aliases deliberately share canonical images.

// Arena and round captions.

pub const arenas: [4]usize = .{ 0, 18, 19, 20 };
pub const backdrops: [4]usize = .{ 120, 121, 122, 123 };
pub const pow: [3]usize = .{ 17, 21, 22 };
pub const bump_block: usize = 119;
pub const caption_five: usize = 23;
pub const caption_round: [9]usize = .{ 24, 25, 26, 27, 28, 29, 30, 31, 32 };
pub const victory_caption: [2][4]usize = .{
    .{ 114, 115, 116, 117 },
    .{ 114, 115, 116, 118 },
};

// Enemies and collectibles.

pub const actor_frames: [20][4]usize = .{
    .{ 33, 34, 33, 34 }, .{ 35, 35, 35, 35 },
    .{ 36, 37, 36, 37 }, .{ 38, 38, 39, 39 },
    .{ 40, 41, 40, 41 }, .{ 40, 41, 40, 41 },
    .{ 40, 41, 40, 41 }, .{ 42, 43, 42, 43 },
    .{ 42, 43, 42, 43 }, .{ 42, 43, 42, 43 },
    .{ 44, 45, 44, 45 }, .{ 35, 35, 35, 35 },
    .{ 46, 46, 46, 46 }, .{ 47, 47, 47, 47 },
    .{ 48, 48, 48, 48 }, .{ 49, 49, 49, 49 },
    .{ 50, 50, 50, 50 }, .{ 51, 51, 51, 51 },
    .{ 52, 52, 52, 52 }, .{ 53, 54, 55, 54 },
};
pub const flipped_frames: [4][4]usize = .{
    .{ 56, 56, 56, 56 },
    .{ 57, 57, 57, 57 },
    .{ 58, 58, 58, 58 },
    .{ 59, 59, 59, 59 },
};
pub const turn: [3][6]usize = .{
    .{ 73, 74, 75, 74, 73, 73 },
    .{ 76, 77, 78, 78, 77, 76 },
    .{ 79, 80, 81, 80, 79, 79 },
};
pub const shell_frames: [4]usize = .{ 60, 61, 62, 63 };
pub const shell_upright: [4]usize = .{ 64, 65, 66, 67 };
pub const koopa_rest: [2]usize = .{ 59, 68 };
pub const angry_crab: [4]usize = .{ 69, 70, 69, 70 };
pub const fast_spiny: [4]usize = .{ 71, 72, 71, 72 };
pub const star: [4]usize = .{ 82, 83, 84, 85 };
pub const pickup: [12]usize = .{ 86, 86, 86, 87, 86, 87, 87, 87, 88, 89, 90, 91 };
pub const dust: [4]usize = .{ 92, 93, 94, 95 };

// Player poses, indexed [player][size] where sized; `players` adds [pose].

pub const players: [2][2][6]usize = .{
    .{ .{ 1, 1, 2, 1, 3, 1 }, .{ 4, 5, 4, 6, 7, 8 } },
    .{ .{ 9, 9, 10, 9, 11, 9 }, .{ 12, 13, 12, 14, 15, 16 } },
};
pub const skid: [2][2]usize = .{ .{ 96, 98 }, .{ 100, 102 } };
pub const win: [2][2]usize = .{ .{ 97, 99 }, .{ 101, 103 } };
pub const death: [2]usize = .{ 104, 109 };
pub const stomped: [2][2]usize = .{ .{ 105, 107 }, .{ 110, 112 } };
pub const kick: [2][2]usize = .{ .{ 106, 108 }, .{ 111, 113 } };

// HUD.

pub const hud_coin: [2]usize = .{ 148, 148 };
pub const hud_wave: [2][12]usize = .{
    .{ 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135 },
    .{ 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147 },
};
