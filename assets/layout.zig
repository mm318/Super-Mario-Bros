//! Image ids into the `game.bin` image table, grouped by what they draw.

// Arena and round captions.

pub const arenas = [_]usize{ 0, 74, 75, 76 };
pub const backdrops: [4]usize = .{ 271, 272, 273, 274 };
pub const pow = [_]usize{ 65, 77, 78 };
pub const bump_block: usize = 270;
pub const caption_five: usize = 79;
pub const caption_round = [_]usize{ 80, 81, 82, 83, 84, 85, 86, 87, 88 };
pub const victory_caption: [2][4]usize = .{
    .{ 262, 263, 264, 265 },
    .{ 266, 267, 268, 269 },
};

// Visual parity extensions: enemies and collectibles.

pub const actor_frames: [20][4]usize = .{
    .{ 93, 94, 95, 96 },     .{ 97, 98, 99, 100 },
    .{ 101, 102, 103, 104 }, .{ 105, 106, 107, 108 },
    .{ 109, 110, 111, 112 }, .{ 113, 114, 115, 116 },
    .{ 117, 118, 119, 120 }, .{ 121, 122, 123, 124 },
    .{ 125, 126, 127, 128 }, .{ 129, 130, 131, 132 },
    .{ 133, 134, 135, 136 }, .{ 137, 138, 139, 140 },
    .{ 141, 142, 143, 144 }, .{ 145, 146, 147, 148 },
    .{ 149, 150, 151, 152 }, .{ 153, 154, 155, 156 },
    .{ 157, 158, 159, 160 }, .{ 161, 162, 163, 164 },
    .{ 165, 166, 167, 168 }, .{ 169, 170, 171, 172 },
};
pub const flipped_frames: [4][4]usize = .{
    .{ 173, 174, 175, 176 },
    .{ 177, 178, 179, 180 },
    .{ 181, 182, 183, 184 },
    .{ 185, 186, 187, 188 },
};
pub const turn: [3][6]usize = .{
    .{ 206, 207, 208, 209, 210, 211 },
    .{ 212, 213, 214, 215, 216, 217 },
    .{ 218, 219, 220, 221, 222, 223 },
};
pub const shell_frames: [4]usize = .{ 189, 190, 191, 192 };
pub const shell_upright: [4]usize = .{ 193, 194, 195, 196 };
pub const koopa_rest: [2]usize = .{ 185, 197 };
pub const angry_crab: [4]usize = .{ 198, 199, 200, 201 };
pub const fast_spiny: [4]usize = .{ 202, 203, 204, 205 };
pub const star: [4]usize = .{ 224, 225, 226, 227 };
pub const pickup: [12]usize = .{ 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239 };
pub const dust: [4]usize = .{ 240, 241, 242, 243 };

// Player poses, indexed [player][size] where sized.

pub const skid: [2][2]usize = .{ .{ 244, 246 }, .{ 248, 250 } };
pub const win: [2][2]usize = .{ .{ 245, 247 }, .{ 249, 251 } };
pub const death: [2]usize = .{ 252, 257 };
pub const stomped: [2][2]usize = .{ .{ 253, 255 }, .{ 258, 260 } };
pub const kick: [2][2]usize = .{ .{ 254, 256 }, .{ 259, 261 } };

// HUD.

pub const digits: [10]usize = .{ 275, 276, 277, 278, 279, 280, 281, 282, 283, 284 };
pub const hud_coin: [2]usize = .{ 327, 328 };
pub const hud_name_cycle: [2][4]usize = .{
    .{ 295, 296, 297, 298 },
    .{ 299, 300, 301, 302 },
};
pub const hud_wave: [2][12]usize = .{
    .{ 303, 304, 305, 306, 307, 308, 309, 310, 311, 312, 313, 314 },
    .{ 315, 316, 317, 318, 319, 320, 321, 322, 323, 324, 325, 326 },
};

// Results screen.

pub const results = [_]usize{ 89, 90, 91, 92 };
pub const result_arrow: usize = 285;
pub const result_blank: usize = 286;
pub const name_cycle: [2][4]usize = .{
    .{ 287, 288, 289, 290 },
    .{ 291, 292, 293, 294 },
};
pub const result_name_initial: [2]usize = .{ 329, 330 };
