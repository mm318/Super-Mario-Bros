//! Native battle simulation. Positions/velocities use sixteenth-pixel units.
const std = @import("std");

pub const tick_rate = 60;
pub const tick_hz: f64 = 60.09881389744051;

pub const Phase = enum { title, ready, playing, paused, round_end, match_end, help };
pub const Sound = enum { jump, bump, kick, coin, hurt, pow, power, win, select, skid };

pub const Input = struct {
    left: bool = false,
    right: bool = false,
    jump: bool = false,
    run: bool = false,
    down: bool = false,
};

pub const PauseOption = enum(u8) { resume_game, restart_game, main_menu };

pub const Platform = struct { x: i32, y: i32, w: i32 };

pub const platforms = [_]Platform{
    .{ .x = 0, .y = 48, .w = 96 },    .{ .x = 160, .y = 48, .w = 96 },
    .{ .x = 64, .y = 96, .w = 128 },  .{ .x = 0, .y = 112, .w = 32 },
    .{ .x = 224, .y = 112, .w = 32 }, .{ .x = 0, .y = 160, .w = 96 },
    .{ .x = 160, .y = 160, .w = 96 }, .{ .x = 0, .y = 208, .w = 256 },
};

pub const Player = struct {
    x: i32 = 0,
    y: i32 = 160 * 16,
    vx: i32 = 0,
    vy: i32 = 0,
    big: bool = true,
    ground: bool = true,
    contact_ground: bool = true,
    facing_left: bool = false,
    invincible: u16 = 0,
    stun: u16 = 0,
    coins: u8 = 0,
    last_jump: bool = false,
    crouch: bool = false,
    anim: u32 = 0,
    ceiling_pause: u8 = 0,
    ceiling_hit: bool = false,
    pow_ground: bool = false,
    pow_inset: i32 = 0,
    skidding: bool = false,
    pending_bounce: bool = false,
    bounce_frame: u32 = 0,
    bounce_vx: ?i32 = null,
    floor_stun: u8 = 0,
    stun_pose: bool = false,
    kick_timer: u8 = 0,
    dead: bool = false,
    gone: bool = false,
    death_delay: u8 = 0,

    pub fn height(self: Player) i32 {
        return if (self.big and !self.crouch) 32 else 16;
    }
};

pub const State = enum { walking, flipped, dead, shell };

pub const Actor = struct {
    active: bool = false,
    kind: u8 = 0,
    state: State = .walking,
    x: i32 = 0,
    y: i32 = 48 * 16,
    vx: i32 = 6,
    vy: i32 = 0,
    timer: u16 = 0,
    age: u32 = 0,
    anim: u32 = 0,
    hits: u8 = 0,
    owner: u8 = 255,
    speed: i32 = 6,
    pipe_timer: u8 = 48,
    pipe_protected: bool = false,
    pipe_bottom: bool = false,
    hop_wait: u8 = 0,
    saved_vx: i32 = 0,
    pair_cooldown: u8 = 0,
    contact_lock: u8 = 0,
    turning: bool = false,
    turn_phase: u8 = 0,
    turn_wait: u8 = 0,
    shell_upright: bool = false,
    koopa_cycle: u8 = 4,
    pickup_timer: u8 = 0,
    facing_left: bool = false,
    stomp_grace: u8 = 0,
    wave_accel: i32 = 1,
    ground: bool = false,

    pub fn inPipe(self: Actor) bool {
        return self.pipe_timer > 0 or self.pipe_protected;
    }

    pub fn collectible(self: Actor) bool {
        return self.kind >= 16;
    }

    pub fn fire(self: Actor) bool {
        return self.kind >= 4 and self.kind <= 9;
    }
};

pub const BlockBump = struct {
    x: i32 = 0,
    y: i32 = 0,
    timer: u8 = 0,

    pub fn lift(b: BlockBump) i32 {
        const trajectory = [_]i32{ 0, 2, 4, 5, 6, 7, 8, 8, 8, 7, 7, 6, 4, 2 };
        return trajectory[@min(b.timer, 13)];
    }
};

pub const Dust = struct { x: i32 = 0, y: i32 = 0, life: u8 = 0 };
pub const Particle = struct { x: i32 = 0, y: i32 = 0, life: u8 = 0 };

pub const Game = struct {
    phase: Phase = .title,
    previous_phase: Phase = .playing,
    players: [2]Player = .{ .{ .x = 64 * 16 }, .{ .x = 176 * 16, .facing_left = true } },
    actors: [24]Actor = @splat(.{}),
    particles: [32]Particle = @splat(.{}),
    dust: [8]Dust = @splat(.{}),
    bumps: [2]BlockBump = @splat(.{}),
    wins: [2]u8 = .{ 0, 0 },
    match_wins: [2]u8 = .{ 0, 0 },
    round: u16 = 1,
    winner: usize = 0,
    victory_tick: u32 = 0,
    death_round: bool = false,
    player_contact_cooldown: u8 = 0,
    pipe_age: [2]u32 = .{ 0, 0 },
    tick: u32 = 0,
    play_tick: u32 = 0,
    timer: u16 = 0,
    pow_uses: u8 = 0,
    pow_respawn: u16 = 0,
    pow_block_x: i32 = -1,
    pow_block_y: i32 = 0,
    shake: u8 = 0,
    pow_timer: u8 = 0,
    bump_x: i32 = 0,
    bump_y: i32 = 0,
    bump_timer: u8 = 0,
    spawn_timer: u16 = 180,
    pending_coins: u8 = 0,
    coin_timer: u16 = 0,
    spawned: u32 = 0,
    spawn_clock: u32 = 0,
    item_meter: u8 = 0,
    mushroom_odds: u8 = 1,
    result_quit: bool = false,
    result_exit: u8 = 0,
    result_exit_tick: u32 = 0,
    result_tick: u8 = 1,
    result_wait: u16 = 0,
    result_palette_flip: bool = false,
    defeated: u32 = 0,
    rng: u32 = 0x3191,
    /// Player 2 is the computer. The app asks `Bot` for its buttons.
    bot: bool = false,
    /// Set on the computer player's lookahead copies: nothing arrives from a
    /// pipe and no hidden block is placed, so looking ahead reveals no surprises.
    forecast: bool = false,
    menu: u8 = 0,
    pause_menu: PauseOption = .resume_game,
    sounds: [16]Sound = undefined,
    sound_count: usize = 0,

    pub fn sound(g: *Game, s: Sound) void {
        if (g.sound_count < g.sounds.len) {
            g.sounds[g.sound_count] = s;
            g.sound_count += 1;
        }
    }

    fn random(g: *Game) u32 {
        const lo: u8 = @as(u8, @truncate(g.rng)) *% 5 +% 1;
        const old: u8 = @truncate(g.rng >> 8);
        const hi: u8 = (old << 1) | @intFromBool((old & 0x80 != 0) == (old & 0x10 != 0));
        g.rng = @as(u32, hi) << 8 | lo;
        return hi ^ lo;
    }

    pub fn start(g: *Game) void {
        const bot = g.bot;
        const seed = g.rng;
        g.* = .{ .bot = bot, .rng = seed };
        g.nextRound();
    }

    pub fn nextRound(g: *Game) void {
        g.players = .{ .{ .x = 64 * 16 }, .{ .x = 176 * 16, .facing_left = true } };
        g.actors = @splat(.{});
        g.particles = @splat(.{});
        g.dust = @splat(.{});
        g.bumps = @splat(.{});
        g.bump_timer = 0;
        g.pow_uses = 0;
        g.pow_respawn = 0;
        g.pow_block_x = -1;
        g.pending_coins = 0;
        g.defeated = 0;
        g.spawned = 0;
        g.spawn_timer = 256;
        g.spawn_clock = 0;
        g.item_meter = 0;
        g.mushroom_odds = 1;
        g.result_quit = false;
        g.result_exit = 0;
        g.coin_timer = 0;
        g.play_tick = 0;
        g.victory_tick = 0;
        g.death_round = false;
        g.player_contact_cooldown = 0;
        g.pipe_age = .{ 0, 0 };
        g.shake = 0;
        g.pow_timer = 0;
        g.phase = .ready;
        g.timer = if (g.round == 1) 232 else 136;
    }

    pub fn resultsInputReady(g: *const Game) bool {
        return g.timer == 0 and g.result_exit == 0 and g.result_wait == 0;
    }

    pub fn activate(g: *Game) void {
        switch (g.phase) {
            .title => {
                if (g.menu == 2) {
                    g.phase = .help;
                } else {
                    g.bot = g.menu == 1;
                    g.start();
                }
            },
            .help => g.phase = .title,
            .paused => switch (g.pause_menu) {
                .resume_game => g.phase = g.previous_phase,
                .restart_game => g.start(),
                .main_menu => g.phase = .title,
            },
            .round_end, .match_end => {
                if (!g.resultsInputReady()) return;
                if (g.result_quit) {
                    g.phase = .title;
                } else {
                    g.result_exit = 17;
                    g.result_exit_tick = g.tick;
                }
            },
            .ready => {},
            else => {},
        }
        g.sound(.select);
    }

    pub fn pause(g: *Game) void {
        if (g.phase == .paused) {
            g.phase = g.previous_phase;
        } else if (g.canPause()) {
            g.previous_phase = g.phase;
            g.phase = .paused;
            g.pause_menu = .resume_game;
        }
    }

    /// Play, the round intro, and the death or victory animation before the results screen.
    pub fn canPause(g: *const Game) bool {
        return switch (g.phase) {
            .playing, .ready => true,
            .round_end, .match_end => g.timer > 16 and g.result_exit == 0,
            else => false,
        };
    }

    /// Moves the title or pause menu cursor, wrapping at either end.
    pub fn navigate(g: *Game, dir: i8) void {
        switch (g.phase) {
            .title => g.menu = @intCast(@mod(@as(i16, g.menu) + dir, 3)),
            .paused => {
                const option = @mod(@as(i16, @backingInt(g.pause_menu)) + dir, 3);
                g.pause_menu = @fromBackingInt(@intCast(option));
            },
            else => return,
        }
        g.sound(.select);
    }

    pub fn win(g: *Game, who: usize) void {
        if (g.phase != .playing) return;
        g.winner = who;
        g.wins[who] += 1;
        if (g.wins[who] == 5) g.match_wins[who] += 1;

        g.result_tick = 1;
        g.result_palette_flip = false;
        g.timer = 208;
        g.victory_tick = 0;
        g.death_round = false;
        g.phase = if (g.wins[who] >= 5) .match_end else .round_end;
        g.result_wait = if (g.phase == .match_end) 312 else 0;
        g.sound(.win);
    }

    fn tickEffects(g: *Game) void {
        if (g.shake > 0) g.shake -= 1;
        if (g.pow_timer > 0) g.pow_timer -= 1;
        if (g.bump_timer > 0) g.bump_timer -= 1;
        for (&g.bumps) |*b| if (b.timer > 0) {
            b.timer -= 1;
        };
        for (&g.dust) |*d| if (d.life > 0) {
            d.life -= 1;
        };
        for (&g.particles) |*p| if (p.life > 0) {
            p.life -= 1;
        };
    }

    fn pickupTick(a: *Actor) void {
        if (a.pickup_timer > 0) {
            a.pickup_timer -= 1;
            if (a.pickup_timer <= 1) a.active = false;
        }
    }

    pub fn killPlayer(g: *Game, who: usize) void {
        if (g.phase != .playing) return;
        g.win(1 - who);
        g.death_round = true;
        g.timer = 271;
        const p = &g.players[who];
        const fallen = p.y >= 256 * 16;
        p.dead = true;
        p.gone = false;
        p.death_delay = if (fallen) 0 else 32;
        p.big = false;
        p.crouch = false;
        p.skidding = false;
        p.invincible = 0;
        p.ceiling_pause = 0;
        p.vx = 0;
        p.vy = if (fallen) 64 else -48;
    }

    fn deadPlayer(g: *Game, p: *Player) void {
        if (p.death_delay > 0) p.death_delay -= 1;
        if (p.gone) {
            if (p.death_delay <= 1) g.timer = 16;
            return;
        }
        if (p.death_delay > 0) return;
        p.y += p.vy;
        if (p.vy < 64) p.vy += 2;
        if (@divFloor(p.y, 16) - 32 >= 224) {
            p.gone = true;
            p.death_delay = 64;
        }
    }

    pub fn update(g: *Game, inputs: [2]Input) void {
        if (g.phase == .paused or g.phase == .help) return;
        g.tick +%= 1;
        if (g.phase == .title) return;

        if (g.phase == .round_end or g.phase == .match_end) {
            if (g.result_exit > 0) {
                g.result_exit -= 1;
                if (g.result_exit == 0) {
                    if (g.phase == .match_end) {
                        const matches = g.match_wins;
                        g.start();
                        if (matches[0] < 6 and matches[1] < 6) g.match_wins = matches;
                    } else {
                        g.round += 1;
                        g.nextRound();
                    }
                }
                return;
            }

            if (g.timer <= 16) {
                if (g.result_wait > 0) g.result_wait -= 1;
                if (g.timer > 0) g.timer -= 1;
                if (g.timer == 0) {
                    g.result_tick +%= 1;
                    if (g.phase == .match_end and g.tick & 7 == 0) {
                        g.result_palette_flip = !g.result_palette_flip;
                    }
                }
                return;
            }

            g.victory_tick +%= 1;
            if (!g.death_round or g.timer > 17) g.timer -= 1;
            g.tickEffects();
            for (&g.players) |*p| if (p.dead) {
                g.deadPlayer(p);
            };

            const p = &g.players[g.winner];
            if (!p.ground or p.vx != 0 or p.floor_stun > 0) g.movePlayer(g.winner, .{});
            g.playerContact();
            for (&g.actors) |*a| if (a.active and a.pickup_timer > 0) {
                pickupTick(a);
            };
            return;
        }

        if (g.phase == .ready) {
            g.spawn_clock +%= 1;
            if (g.timer > 0) g.timer -= 1 else g.phase = .playing;
            return;
        }

        g.play_tick +%= 1;
        g.spawn_clock +%= 1;

        // The old POW timer is visible to players before the effect ticks.
        if (g.pow_timer > 0) for (&g.players) |*p| {
            p.pending_bounce = true;
            p.bounce_frame = g.tick;
        };
        g.tickEffects();
        for (&g.actors) |*a| a.pipe_protected = a.pipe_timer > 0;

        // Cartridge players and enemy slots are processed from high to low.
        g.movePlayer(1, inputs[1]);
        g.movePlayer(0, inputs[0]);
        g.playerContact();
        var slot: usize = g.actors.len;
        while (slot > 0) {
            slot -= 1;
            if (g.actors[slot].active and g.phase == .playing) g.moveActor(&g.actors[slot]);
        }

        if (g.phase == .playing) g.spawn();
        for (&g.pipe_age) |*age| age.* +%= 1;

        if (g.pow_respawn > 0) {
            g.pow_respawn -= 1;
            if (g.pow_respawn % 8 == 0 and g.pow_uses > 0) g.pow_uses -= 1;
            if (g.pow_respawn == 0) g.pow_block_x = -1;
        }
    }

    fn movePlayer(g: *Game, i: usize, input: Input) void {
        const p = &g.players[i];
        if (p.dead) return;
        const bounce = p.pending_bounce and g.tick >= p.bounce_frame;
        if (bounce) p.pending_bounce = false;
        p.stun_pose = false;
        if (p.kick_timer > 0) p.kick_timer -= 1;
        p.ground = false;

        // POW's floor flag is consumed on the following player update ($26:D49E).
        if (p.pow_ground and g.pow_uses < 3 and p.vy >= 0) {
            const top = @divFloor(p.y, 16) - 32;
            p.y = (@divFloor(top, 8) * 8 + p.pow_inset + 32) * 16 + @mod(p.y, 16);
            p.vy = 0;
            p.ground = true;
        }
        p.pow_ground = false;

        if (p.vy >= 0) for (platforms) |plat| {
            const top = plat.y * 16;
            const pixel_y = @divFloor(p.y, 16) * 16;
            if (pixel_y >= top and pixel_y < top + 8 * 16 and
                overlapArena(p.x + 4 * 16, 8 * 16, plat.x * 16, plat.w * 16))
            {
                p.y = top + @mod(p.y, 16);
                p.vy = 0;
                p.ground = true;
            }
        };

        if (bounce and p.ground) {
            p.vy = -56;
            if (p.bounce_vx) |vx| p.vx = vx;
            p.floor_stun = 18;
            p.ceiling_pause = 0;
            g.sound(.bump);
        }
        if (bounce) p.bounce_vx = null;

        const floor_locked = p.floor_stun > 0;
        if (p.ground and p.floor_stun > 0) {
            p.floor_stun -= 1;
            p.stun_pose = true;
        }
        if (p.invincible > 0) p.invincible -= 1;
        if (p.stun > 0) p.stun -= 1;

        var control: Input = if (floor_locked) .{} else input;
        if (g.player_contact_cooldown > 0) control.down = false;
        if (p.ground) p.crouch = control.down;
        const dir: i32 = if (control.left) -1 else if (control.right) 1 else 0;
        const cap: i32 = if (control.run)
            (if (dir < 0) (if (p.big) @as(i32, 28) else 23) else (if (p.big) @as(i32, 29) else 24))
        else
            (if (dir < 0) (if (p.big) @as(i32, 12) else 14) else (if (p.big) @as(i32, 14) else 12));
        if (p.stun == 0 and !p.crouch) {
            if (dir != 0) {
                const target = dir * cap;
                p.vx += std.math.sign(target - p.vx);
                p.facing_left = dir < 0;
            } else if (p.ground) {
                p.vx -= std.math.sign(p.vx);
            }
        } else if (p.ground) p.vx -= std.math.sign(p.vx);

        const was_skidding = p.skidding;
        p.skidding = p.ground and !p.crouch and
            @as(i32, if (p.facing_left) -1 else 1) * p.vx < 0 and p.stun == 0;
        if (p.skidding and !was_skidding) g.sound(.skid);
        if (p.skidding and g.tick % 4 == 0) {
            for (&g.dust) |*d| if (d.life == 0) {
                d.* = .{ .x = p.x + 8 * 16, .y = p.y - 8 * 16, .life = 19 };
                break;
            };
        }

        const duck_jump = p.ground and p.crouch and control.jump and !p.last_jump and p.stun == 0;
        if (p.stun == 0 and p.ground and control.jump and !p.last_jump) {
            const jump_table = [_]i32{
                -66, -66, -66, -66, -66, -66, -66,
                -54, -56, -58, -60, -62, -64, -66,
            };
            p.vy = jump_table[@min(@abs(p.vx) / 4, jump_table.len - 1)];
            p.ground = false;
            g.sound(.jump);
        }
        p.last_jump = input.jump;
        if (bounce and p.vy < 0) p.ground = false;

        p.x = wrap(p.x + p.vx);
        if (p.vx != 0) {
            const step_table = [_]u32{ 16, 32, 64, 96, 128, 160, 192, 224 };
            p.anim +%= step_table[@min(@abs(p.vx) / 4, 7)];
        }

        if (p.ceiling_pause > 0) {
            p.ceiling_pause -= 1;
            if (p.ceiling_pause > 0) return;
        }
        if (p.ceiling_hit and p.vy < 0) {
            p.ceiling_hit = false;
            const top = @divFloor(p.y, 16) - 32;
            const inset: i32 = if (p.big and !p.crouch) 10 else 14;
            p.y = (@divFloor(top, 16) * 16 + inset + 32) * 16 + @mod(p.y, 16);
            p.ceiling_pause = @intCast((@abs(p.vy) -| 1) / 8 + 4 + (((@abs(p.vy) -| 1) >> 2) & 1));
            p.vy = 0;
        }
        p.y += p.vy;
        p.ceiling_hit = false;
        {
            const ram_top = @divFloor(p.y, 16) - 32;
            const sample = ram_top + @as(i32, if (p.big and !p.crouch) 5 else 16);
            if (@mod(sample, 16) >= 9) for (platforms) |plat| {
                if (plat.y != @divFloor(sample, 16) * 16 or
                    !overlapArena(p.x + 8 * 16, 1, plat.x * 16, plat.w * 16)) continue;
                p.ceiling_hit = true;
                const tile_x = @mod(@divFloor(@divFloor(p.x, 16) + 8, 16) * 16, 256);
                var exists = false;
                for (g.bumps) |block| {
                    if (block.timer > 0 and block.x == tile_x and block.y == plat.y) exists = true;
                }
                if (p.vy < 0 and !exists and plat.y != 208) g.bump(p.x + 8 * 16, plat.y);
                break;
            };
        }

        if (p.y > 256 * 16) g.killPlayer(i);
        if (p.vy < 64) p.vy += @as(i32, if (p.vy < 0 and control.jump and !duck_jump) 2 else 5);

        p.contact_ground = playerFloorProbe(p.*);
        switch (powInteraction(p.*, g.pow_uses)) {
            .standing => {
                p.pow_ground = true;
                p.pow_inset = powInset(g.pow_uses);
            },
            .hit => {
                p.y = (if (p.big and !p.crouch) @as(i32, 201) else 185) * 16 + @mod(p.y, 16);
                p.ceiling_pause = if (p.big and !p.crouch) 16 else 8;
                p.vy = 0;
                g.hitPow();
            },
            .none => {},
        }
    }

    pub fn bump(g: *Game, x: i32, y: i32) void {
        g.bump_x = @mod(@divFloor(x, 16), 256);
        g.bump_y = y;
        g.bump_timer = 13;

        const tile_x = @divFloor(g.bump_x, 16) * 16;
        var slot: usize = 0;
        for (g.bumps, 0..) |block, n| {
            if (block.timer > 0 and block.x == tile_x and block.y == y) {
                slot = n;
                break;
            }
            if (block.timer < g.bumps[slot].timer) slot = n;
        }
        g.bumps[slot] = .{ .x = tile_x, .y = y, .timer = 13 };
        g.sound(.bump);

        if (g.pow_uses == 3 and g.pow_respawn == 0 and y == g.pow_block_y and
            g.bump_x >= g.pow_block_x and g.bump_x < g.pow_block_x + 16)
        {
            g.pow_respawn = 24;
            g.sound(.power);
        }

        for (&g.actors) |*a| {
            if (!a.active or a.inPipe() or a.collectible() or a.fire() or
                a.state == .dead or a.vy < 0) continue;
            if (@abs(a.y - y * 16) < 12 * 16 and @abs(a.x + 8 * 16 - x) < 22 * 16) g.flip(a);
        }

        for (&g.players) |*p| {
            if (@abs(p.y - y * 16) >= 4 * 16 or p.vy < 0) continue;
            const px = @divFloor(p.x, 16);
            const left = @mod(px + 4 - tile_x, 256) < 16;
            const right = @mod(px + 12 - tile_x, 256) < 16;
            if (!left and !right) continue;
            p.pending_bounce = true;
            p.bounce_frame = g.tick + 1;
            p.bounce_vx = if (left and right)
                (if (@mod(px, 16) & 8 == 0) @as(i32, 4) else -4)
            else if (left)
                @as(i32, 8)
            else
                -8;
        }
    }

    pub fn hitPow(g: *Game) void {
        if (g.pow_uses >= 3) return;
        g.pow_uses += 1;
        if (g.pow_uses == 3 and !g.forecast) g.choosePowBlock();
        g.shake = 16;
        g.pow_timer = 16;
        g.sound(.pow);

        for (&g.actors) |*a| {
            if (!a.active or a.inPipe() or a.state == .dead) continue;

            if (a.fire()) {
                a.active = false;
                continue;
            }
            if (a.collectible()) continue;
            if (a.ground and a.vy >= 0) g.flip(a);
        }
    }

    fn flip(g: *Game, a: *Actor) void {
        _ = g;
        a.turning = false;
        a.contact_lock = 0;
        if (a.kind == 10) {
            a.shell_upright = false;
            if (a.koopa_cycle > 0) a.koopa_cycle -= 1;
        }

        if (a.state == .flipped) {
            a.state = .walking;
            a.timer = 0;
            a.vy = -32;
            a.vx = if (a.vx < 0) -a.speed else a.speed;
            return;
        }

        if (a.kind == 2 and a.hits == 0) {
            a.hits = 1;
            a.speed = faster(a.speed);
            a.vx = if (a.vx < 0) -a.speed else a.speed;
            a.vy = -24;
            return;
        }
        a.state = .flipped;
        a.vy = -32;
        a.timer = 510;
        a.ground = false;
        a.hop_wait = 0;
    }

    pub fn addActor(g: *Game, kind: u8, right_pipe: bool) ?*Actor {
        const speed: i32 = if (kind == 19) 10 else if (kind >= 16) 16 else 6;
        for (&g.actors, 0..) |*a, slot| {
            if ((kind == 10 and slot != 11) or (kind != 10 and slot == 11) or a.active) continue;
            a.* = .{
                .active = true,
                .kind = kind,
                .x = if (right_pipe) 224 * 16 else 16 * 16,
                .y = 48 * 16,
                .vx = if (right_pipe) -speed else speed,
                .speed = speed,
                .facing_left = right_pipe,
                .pipe_timer = if (kind >= 16) 16 else 48,
            };
            return a;
        }
        return null;
    }

    fn choosePipe(g: *Game) bool {
        const right = g.pipe_age[0] < g.pipe_age[1];
        g.pipe_age[@intFromBool(right)] = 0;
        return right;
    }

    pub fn battleActor(g: *Game, kind: u8) ?*Actor {
        const first: usize = if (kind == 10) 11 else if (kind >= 16) 7 else if (kind >= 4) 5 else 0;
        const last: usize = if (kind == 10) 11 else if (kind >= 16) 8 else if (kind >= 4) 6 else 3;
        var slot = last + 1;
        while (slot > first) {
            slot -= 1;
            const a = &g.actors[slot];
            if (a.active) continue;
            const right = g.choosePipe();
            const speed: i32 = if (kind >= 16) 16 else 6;
            a.* = .{
                .active = true,
                .kind = kind,
                .x = @as(i32, if (right) 224 else 16) * 16,
                .y = 48 * 16,
                .vx = if (right) -speed else speed,
                .speed = speed,
                .facing_left = right,
                .pipe_timer = if (kind >= 16) 16 else 48,
            };
            return a;
        }
        return null;
    }

    fn choosePowBlock(g: *Game) void {
        var r = g.random() & 15;
        while (r >= 12) r = g.random() & 15;
        const choice = g.random() & 3;
        var y: i32 = 0;
        if (choice == 0 or choice == 3) {
            y = if (choice == 0) 48 else 160;
            if (r >= 6) r += 4;
        } else if (r >= 10) {
            r += 4;
            y = 112;
        } else if (r < 2) {
            y = 112;
        } else {
            r += 2;
            y = 96;
        }
        g.pow_block_x = @as(i32, @intCast(r)) * 16;
        g.pow_block_y = y;
    }

    pub fn spawn(g: *Game) void {
        if (g.forecast) return;
        if (g.spawn_clock % 256 == 0) {
            const sequence = [_]u8{
                0, 0, 3, 0, 0, 0,
                0, 0, 3, 2, 0, 2,
                2, 2, 3, 2, 2, 2,
                0, 1, 3, 1, 0, 1,
                1, 1, 3, 1, 1, 1,
                2, 1, 3, 2, 1, 2,
                1, 2, 3, 0, 1, 2,
                1, 2, 3, 1, 2, 1,
                0, 1, 2, 3, 0, 1,
            };
            const kinds = [_]u8{ 0, 3, 2, 10 };
            var normal: u8 = 0;
            var koopa = false;
            for (g.actors) |a| if (a.active and a.state != .dead) {
                if (a.kind == 10) {
                    koopa = true;
                } else if (!a.collectible() and !a.fire()) {
                    normal += 1;
                }
            };

            var attempts: u8 = 0;
            while (attempts < 6) : (attempts += 1) {
                const kind = kinds[sequence[@as(usize, @min(g.round - 1, 8)) * 6 + g.spawned % 6]];
                if (kind == 10 and koopa) {
                    g.spawned += 1;
                    continue;
                }
                if ((kind == 10 and !koopa) or (kind != 10 and normal < 4)) {
                    if (g.battleActor(kind) != null) g.spawned += 1;
                }
                break;
            }
        }

        if (g.spawn_clock % 256 == 128) {
            const n = (g.spawn_clock + 128) / 256;
            if (n % 8 == 0) {
                var count: u8 = 0;
                for (g.actors) |a| if (a.active and a.fire()) {
                    count += 1;
                };
                if (count < 2) if (g.battleActor(7)) |a| {
                    a.x = if (n % 16 == 0) 232 * 16 else 8 * 16;
                    a.y = g.players[g.random() & 1].y - 16 * 16;
                    a.vx = if (n % 16 == 0) -16 else 16;
                    a.pipe_timer = 0;
                };
            } else {
                g.item_meter +%= 1;
                var items: u8 = 0;
                for (g.actors) |a| if (a.active and (a.kind == 16 or a.kind == 17)) {
                    items += 1;
                };
                if (g.item_meter % 4 == 0 and items < 2) {
                    const mystery = (g.random() & 31) < g.mushroom_odds;
                    if (g.battleActor(if (mystery) 17 else 16) != null) {
                        g.mushroom_odds = if (mystery) 1 else g.mushroom_odds +| 1;
                    }
                }
            }
        }

        if (g.pending_coins > 0) {
            if (g.coin_timer > 0) g.coin_timer -= 1 else {
                if (g.addActor(19, g.random() & 1 != 0) != null) g.pending_coins -= 1;
                g.coin_timer = 16;
            }
        }
    }

    pub fn actorSlot(g: *const Game, a: *const Actor) usize {
        return (@intFromPtr(a) - @intFromPtr(&g.actors[0])) / @sizeOf(Actor);
    }

    /// Whether an item stands on a block that is still displaced by a bump.
    fn onBumpedBlock(g: *const Game, a: Actor) bool {
        // Coins are half as wide as mushrooms and probe a single point.
        const feet = if (a.kind == 19) [2]i32{ 4, 4 } else [2]i32{ 4, 12 };
        for (g.bumps) |b| {
            if (b.timer == 0 or b.y != @divFloor(a.y, 16)) continue;
            for (feet) |foot| {
                if (@mod(@divFloor(a.x, 16) + foot - b.x, 256) < 16) return true;
            }
        }
        return false;
    }

    /// A struck block tosses the item standing on it, and a POW tosses every
    /// item on the ground ($26:E47C..E586). A block also slows a coin down or
    /// turns a mushroom around. That part differs from the original on purpose:
    /// there a coin always leaves to the right, and a mushroom's direction
    /// depends on which foot was over the block.
    fn tossItem(g: *const Game, a: *Actor) void {
        if (!a.ground or a.inPipe()) return;
        const struck = g.onBumpedBlock(a.*);
        if (!struck and g.pow_timer == 0) return;

        a.vy = -32;
        if (!struck) return;
        if (a.kind == 19) {
            a.speed = 6;
            a.vx = std.math.sign(a.vx) * a.speed;
        } else a.vx = -a.vx;
    }

    fn actorFloor(a: *Actor) void {
        a.ground = false;
        if (a.vy < 0) return;
        for (platforms) |plat| {
            const pixel_y = @divFloor(a.y, 16);
            const left_foot = (@divFloor(a.x, 16) + 4) * 16;
            const right_foot = (@divFloor(a.x, 16) + 12) * 16;
            if (pixel_y >= plat.y and pixel_y < plat.y + 6 and
                (overlapArena(left_foot, 1, plat.x * 16, plat.w * 16) or
                    overlapArena(right_foot, 1, plat.x * 16, plat.w * 16)))
            {
                a.y = plat.y * 16 + @mod(a.y, 16);
                a.vy = 0;
                a.ground = true;
                return;
            }
        }
    }

    fn returnPipe(g: *Game, a: *Actor) bool {
        if (a.y < 176 * 16 or a.state == .flipped or a.fire()) return false;
        const right = !a.facing_left;
        const x = @mod(@divFloor(a.x, 16), 256) & ~@as(i32, 1);
        const entrance: i32 = if (right) 208 else 32;
        const outlet: i32 = if (right) 224 else 16;

        if (x == entrance) {
            a.pipe_timer = if (a.kind == 10) (if (a.state == .shell) @as(u8, 40) else 104) else 96;
            a.pipe_bottom = true;
            a.pipe_protected = true;
        } else if (x == outlet and a.pipe_timer > 0 and a.pipe_bottom) {
            if (a.collectible() or g.forecast) {
                a.active = false;
                return true;
            }
            const side: usize = if (g.pipe_age[0] >= g.pipe_age[1]) 0 else 1;
            g.pipe_age[side] = 0;
            a.x = @as(i32, if (side == 0) 16 else 224) * 16 + @mod(a.x, 16);
            a.y = 48 * 16 + @mod(a.y, 16);
            const speed: i32 = @intCast(@abs(a.vx));
            a.vx = if (side == 0) speed else -speed;
            a.pipe_bottom = false;
            a.pipe_protected = true;
            return true;
        }
        return false;
    }

    fn turnActor(a: *Actor) void {
        if (a.state == .walking and (a.kind == 0 or a.kind == 2 or a.kind == 10)) {
            a.turning = true;
            a.turn_phase = 0;
            a.turn_wait = 8;
            a.pair_cooldown = 48;
            a.contact_lock = 0;
        } else a.vx = -a.vx;
    }

    fn turnTick(a: *Actor) void {
        if (!a.turning) return;
        if (a.turn_wait > 0) a.turn_wait -= 1;
        if (a.turn_wait != 0) return;
        a.turn_phase += 1;
        const last: u8 = if (a.kind == 2) 6 else 5;
        if (a.turn_phase == last) {
            a.turning = false;
            a.pair_cooldown = 16;
            return;
        }
        if (a.turn_phase == (if (a.kind == 2) @as(u8, 4) else 3)) {
            a.vx = -a.vx;
            a.facing_left = !a.facing_left;
        }
        const spiny = [_]u8{ 8, 8, 12, 8, 8 };
        const crab = [_]u8{ 8, 8, 6, 6, 8, 8 };
        a.turn_wait = if (a.kind == 2)
            crab[a.turn_phase]
        else if (a.kind == 0)
            spiny[a.turn_phase]
        else
            8;
    }

    fn pairContacts(g: *Game, a: *Actor) void {
        const slot = g.actorSlot(a);
        if (slot == 0 or (slot + g.tick) & 1 == 0 or
            a.inPipe() or a.turning or a.contact_lock > 0) return;

        var n = slot;
        while (n > 0) {
            n -= 1;
            const other = &g.actors[n];
            if (!other.active or other.state == .dead or other.kind == 7 or other.kind == 8 or
                other.inPipe() or other.turning) continue;
            if (a.pair_cooldown > 0 and other.pair_cooldown > 0) continue;
            if (!actorsTouch(a.*, other.*)) continue;

            if (a.state == .shell) {
                // $26:E7D7 bumps/revives ordinary enemies; it awards no defeat/coin.
                if (other.kind >= 7 or other.pair_cooldown > 0) continue;
                if (other.state == .walking) {
                    other.vy = if (other.kind == 3) -16 else -32;
                } else if (other.state == .flipped) {
                    other.saved_vx = if (other.facing_left) -other.speed else other.speed;
                    other.state = .walking;
                    other.timer = 0;
                    other.hop_wait = 0;
                    other.vx = if (a.vx < 0) -16 else 16;
                    other.vy = -32;
                } else continue;
                other.ground = false;
                other.pair_cooldown = 40;
                g.star(midpoint(a.x, other.x), @divFloor(a.y + other.y, 2) - 16 * 16);
                g.sound(.kick);
                continue;
            }

            if (!a.ground or !other.ground) continue;
            const toward_a = (a.x < other.x and a.vx > 0) or (a.x >= other.x and a.vx < 0);
            const toward_b = (other.x < a.x and other.vx > 0) or (other.x >= a.x and other.vx < 0);

            if (a.contact_lock == 0) {
                a.pair_cooldown = 40;
                if (a.state == .walking) {
                    a.contact_lock = 16;
                    a.anim = 8;
                }
                if (toward_a) turnActor(a);
            }

            if (other.contact_lock == 0) {
                other.pair_cooldown = 40;
                if (other.state == .walking) {
                    other.contact_lock = 16;
                    other.anim = 8;
                }
                if (toward_b) turnActor(other);
            }
        }
    }

    pub fn moveActor(g: *Game, a: *Actor) void {
        a.age +%= 1;
        const slot = g.actorSlot(a);
        if (a.pickup_timer > 0) {
            pickupTick(a);
            return;
        }

        if (a.state == .dead) {
            if (@divFloor(a.y, 16) - 16 >= 224) {
                if (g.forecast) {
                    a.active = false;
                    return;
                }
                const right = g.choosePipe();
                a.* = .{
                    .active = true,
                    .kind = 19,
                    .x = @as(i32, if (right) 224 else 16) * 16,
                    .y = 48 * 16,
                    .vx = if (right) -10 else 10,
                    .speed = 10,
                    .facing_left = right,
                    .pipe_timer = 32,
                };
                return;
            }
            a.x = wrap(a.x + a.vx);
            a.y += a.vy;
            a.vy += if (a.vy < 64) @as(i32, 3) else 1;
            if (g.tick & 1 == 0) a.vx -= std.math.sign(a.vx);
            return;
        }

        if (a.contact_lock > 0) a.contact_lock -= 1;
        if (a.contact_lock > 0) return;
        if (a.pair_cooldown > 0) a.pair_cooldown -= 1;

        if (a.pipe_timer > 0) {
            a.pipe_protected = true;
            a.pipe_timer -= 1;
            if (a.pipe_timer == 0 and a.state == .shell) {
                a.state = .walking;
                a.speed = if (a.koopa_cycle == 0) 24 else 6;
                if (a.koopa_cycle == 0) a.koopa_cycle = 4;
                a.vx = if (a.vx < 0) -a.speed else a.speed;
                a.pipe_timer = 60;
                a.pipe_bottom = false;
                return;
            }
        }

        if (a.state == .walking and a.vx != 0) a.facing_left = a.vx < 0;

        if (a.fire()) {
            a.anim +%= 1;
            a.x += a.vx;
            a.y += a.vy;
            a.vy += a.wave_accel;
            if (a.vy >= 16 or a.vy <= -16) a.wave_accel = -a.wave_accel;
            if (a.x <= 0 or a.x >= 240 * 16) a.active = false;
        } else if (a.state == .flipped) {
            if (a.timer > 0) a.timer -= 1;
            if (a.timer == 0) {
                a.state = .walking;
                a.speed = if (a.kind == 10)
                    (if (a.koopa_cycle == 0) 24 else faster(@intCast(@abs(a.saved_vx))))
                else
                    faster(a.speed);
                a.saved_vx = 0;
                if (a.kind == 10 and a.koopa_cycle == 0) a.koopa_cycle = 4;
                a.vx = if (a.facing_left) -a.speed else a.speed;
                return;
            }
            actorFloor(a);
            if (a.ground) a.vx = 0;
            a.x = wrap(a.x + a.vx);
            a.y += a.vy;
            if (a.vy < 64) a.vy += 2;
        } else {
            if (g.returnPipe(a)) return;
            const was_turning = a.turning;
            if (a.kind == 3 and a.state == .walking) {
                if (a.hop_wait > 0) a.hop_wait -= 1;
                if (a.hop_wait <= 1 or a.pipe_timer > 0) {
                    if (a.hop_wait == 1 and a.pipe_timer == 0) a.vy = -28;
                    const step: i32 = if (a.pipe_timer > 0) (if (a.vx < 0) -6 else 6) else a.vx;
                    a.x = wrap(a.x + step);
                    a.y += a.vy;
                    if (a.vy < 64) a.vy += 1;
                }
                actorFloor(a);
                if (a.ground) {
                    if (a.saved_vx != 0) {
                        a.vx = a.saved_vx;
                        a.saved_vx = 0;
                    }
                    if (a.hop_wait == 0) a.hop_wait = 16;
                }
                if (a.pipe_timer > 0 and a.ground) {
                    a.hop_wait = 0;
                    a.vy = 0;
                }
                if (a.ground) a.anim = 8 else a.anim +%= 4;
            } else {
                if (!was_turning) {
                    const vx: i32 = if (a.pipe_timer > 0)
                        (if (a.facing_left) @as(i32, -6) else 6)
                    else
                        a.vx;
                    a.x = wrap(a.x + vx);
                    a.y += a.vy;
                    if (a.vy < 64) a.vy += 2;
                }
                actorFloor(a);
                if (a.ground and a.saved_vx != 0) {
                    a.vx = a.saved_vx;
                    a.saved_vx = 0;
                }
                if (!was_turning and a.state == .walking and a.ground) {
                    a.anim +%= 1 + @as(u32, @intFromBool(a.kind == 2)) +
                        @as(u32, @intFromBool(a.hits > 0 or a.speed > 6)) +
                        @as(u32, @intFromBool(a.pipe_timer > 0));
                }
                if (!a.ground and a.state == .walking and a.kind < 7) a.anim = 0;
                if (a.kind == 19) a.anim +%= 1;
                if (a.collectible()) g.tossItem(a);
            }
            if (was_turning) turnTick(a);
        }

        if (a.state == .shell and a.timer > 0) a.timer -= 1;
        if (!a.inPipe() and (a.state == .shell or !a.collectible())) g.pairContacts(a);

        if (a.stomp_grace > 0) {
            a.stomp_grace -= 1;
            return;
        }

        // Player and object contacts use the cartridge's centers and inclusive radii.
        if (a.inPipe() or (slot + g.tick) & 1 != 0) return;
        var player: usize = 2;
        while (player > 0) {
            player -= 1;
            const p = &g.players[player];
            if (!a.active or g.phase != .playing) break;
            if (p.dead or !playerTouches(p.*, a.*)) continue;
            if (a.state == .shell and a.owner == player and a.timer > 0) continue;
            if (a.kind == 19) {
                if (a.pickup_timer > 0) continue;
                a.pickup_timer = 15;
                p.coins += 1;
                g.sound(.coin);
                if (p.coins >= 5) g.win(player);
                break;
            } else if (a.kind == 16) {
                a.active = false;
                p.big = true;
                p.invincible = 90;
                g.sound(.power);
            } else if (a.kind == 17) {
                a.active = false;
                const old_x = p.x;
                const old_y = p.y;
                const big = p.big;
                if (big != g.players[1 - player].big) {
                    p.big = g.players[1 - player].big;
                    g.players[1 - player].big = big;
                } else {
                    p.x = g.players[1 - player].x;
                    p.y = g.players[1 - player].y;
                    g.players[1 - player].x = old_x;
                    g.players[1 - player].y = old_y;
                }
                g.players[0].invincible = 90;
                g.players[1].invincible = 90;
                g.shake = 12;
                g.sound(.power);
            } else if (a.state == .flipped) {
                if (p.invincible > 0 and a.kind != 10) continue;
                g.star(midpoint(a.x, p.x), @divFloor(a.y - 16 * 16 + p.y, 2));
                p.kick_timer = 12;
                if (a.kind == 10) {
                    a.state = .shell;
                    a.vx = if (@mod(@divFloor(p.x - a.x, 16), 256) < 128) -32 else 32;
                    a.facing_left = a.vx < 0;
                    a.owner = @intCast(player);
                    a.timer = 32;
                } else {
                    a.state = .dead;
                    a.vy = -32;
                    a.vx = if (p.vx < 0) -32 else 32;
                    g.defeated += 1;
                }
                g.sound(.kick);
            } else if (a.kind == 10 and p.vy >= 0 and
                @divFloor(p.y, 16) - 12 < @divFloor(a.y, 16) - 16)
            {
                if (a.state == .walking) a.shell_upright = true;
                a.state = .flipped;
                a.timer = 510;
                a.vy = 0;
                a.stomp_grace = 16;
                if (a.koopa_cycle > 0) a.koopa_cycle -= 1;
                p.vy = -64;
                g.star(midpoint(a.x, p.x), @divFloor(a.y - 16 * 16 + p.y, 2));
                g.sound(.bump);
            } else if (p.invincible == 0 and p.stun == 0) {
                if (p.big) {
                    p.big = false;
                    p.invincible = 120;
                    g.sound(.hurt);
                } else g.killPlayer(player);
            }
        }
    }

    pub fn playerContact(g: *Game) void {
        const a = &g.players[0];
        const b = &g.players[1];
        if (a.dead or b.dead) return;
        if (g.player_contact_cooldown > 0) {
            g.player_contact_cooldown -= 1;
            return;
        }

        const ax = @mod(@divFloor(a.x, 16), 256);
        const bx = @mod(@divFloor(b.x, 16), 256);
        const ay = @mod(@divFloor(a.y, 16) - 32, 256);
        const by = @mod(@divFloor(b.y, 16) - 32, 256);
        const abig = a.big and !a.crouch;
        const bbig = b.big and !b.crouch;
        const ac = ay + @as(i32, if (abig) 16 else 24);
        const bc = by + @as(i32, if (bbig) 16 else 24);
        const ry: i32 = @as(i32, if (abig) 12 else 6) + @as(i32, if (bbig) 12 else 6);

        if (@abs(arenaDelta(ax, bx)) > 12 or
            @abs(arenaDelta(ac, bc)) > @as(u32, @intCast(ry))) return;
        g.player_contact_cooldown = 12;

        // The title battle leaves the shared $19AA offset zero. Branching uses
        // cartridge top Y, even for small/ducking players ($26:DA36).
        const dy = arenaDelta(ay, by);
        if (@abs(dy) >= 8) {
            const upper: usize = if (ay < by) 0 else 1;
            const lower = 1 - upper;
            const up = &g.players[upper];
            const down = &g.players[lower];
            const ux = if (upper == 0) ax else bx;
            const lx = if (upper == 0) bx else ax;
            const star_x = midpoint(a.x, b.x);

            up.x = wrap(up.x + @as(i32, if (ux < lx) -16 else 16));
            if (up.vy >= 0) {
                up.vy = -48;
                if (up.contact_ground) up.floor_stun = 0;
            }

            down.vy = 0;
            if (down.contact_ground) {
                down.floor_stun = 12;
                g.sound(.bump);
            }

            const lower_top = if (lower == 0) ay else by;
            g.star(star_x, (lower_top + @as(i32, if (down.big) -8 else 8)) * 16);
        } else {
            var direction: usize = if (ax < bx) 1 else 0;
            if ((ax ^ bx) & 128 != 0 and (ax > 239 or bx > 239)) direction += 1;
            const right = direction & 1 == 0;
            a.vx = if (right) 16 else -16;
            b.vx = -a.vx;
            if (!a.big and b.big) a.vx *= 2;
            if (!b.big and a.big) b.vx *= 2;
            b.facing_left = !right;
            a.facing_left = right;
            g.star(
                @mod(ax + @as(i32, if (ax < bx) 8 else -8), 256) * 16,
                @mod(ay + @as(i32, if (a.big and b.big) 8 else 20), 256) * 16,
            );
        }
    }

    fn star(g: *Game, x: i32, y: i32) void {
        for (&g.particles) |*p| if (p.life == 0) {
            p.* = .{ .x = x, .y = y, .life = 19 };
            return;
        };
    }
};

// $26:D4E3 probes the two feet after movement, before POW's later actor pass.
pub fn playerFloorProbe(p: Player) bool {
    if (p.vy < 0 or @mod(@divFloor(p.y, 16) - 32, 16) >= 6) return false;
    const y = @divFloor(@divFloor(p.y, 16), 16) * 16;
    const x = @divFloor(p.x, 16);
    for (platforms) |plat| {
        if (plat.y != y) continue;
        for ([_]i32{ 4, 12 }) |offset| if (@mod(x + offset - plat.x, 256) < plat.w) return true;
    }
    return false;
}

pub const PowContact = enum { none, standing, hit };

/// Pixel centers/radii and inclusive edges from $26:EDB4..EE64.
/// Player y is feet; cartridge top is always feet minus 32, including small players.
pub fn powInteraction(p: Player, used: u8) PowContact {
    if (used >= 3) return .none;
    const dx = @mod(@divFloor(p.x, 16) + 8 - 128 + 128, 256) - 128;
    if (@abs(dx) > 12) return .none;
    const small = !p.big or p.crouch;
    const top = @divFloor(p.y, 16) - 32;
    const center = top + @as(i32, if (!p.big) 24 else if (p.crouch) 26 else 16);
    const dy = @abs(center - @as(i32, if (small) 160 else 152));
    const inset = powInset(used);
    if (dy > @as(u32, @intCast(@as(i32, if (small) 16 else 24) - inset))) return .none;
    if (@mod(top - inset, 256) < 128) {
        if ((!small and dy >= 17) or p.vy < 0) return .none;
        return .standing;
    }
    if (top + inset >= 144 and p.vy < 0) return .hit;
    return .none;
}

fn arenaDelta(a: i32, b: i32) i32 {
    return @mod(a - b + 128, 256) - 128;
}

fn midpoint(a: i32, b: i32) i32 {
    return a + @divFloor(arenaDelta(@divFloor(b, 16), @divFloor(a, 16)), 2) * 16;
}

fn actorsTouch(a: Actor, b: Actor) bool {
    const ar: i32 = if (a.kind == 10) 8 else 6;
    const br: i32 = if (b.kind == 10) 8 else 6;
    const ay = @divFloor(a.y, 16) - @as(i32, if (a.kind == 10) 10 else 8);
    const by = @divFloor(b.y, 16) - @as(i32, if (b.kind == 10) 10 else 8);
    const ax = @divFloor(a.x, 16) + @as(i32, if (a.kind == 19) 4 else 8);
    const bx = @divFloor(b.x, 16) + @as(i32, if (b.kind == 19) 4 else 8);
    return @abs(arenaDelta(ax, bx)) <= @as(u32, @intCast(ar + br)) and
        @abs(ay - by) <= @as(u32, @intCast(ar + br));
}

fn playerTouches(p: Player, a: Actor) bool {
    const big = p.big and !p.crouch;
    const py = @divFloor(p.y, 16) - @as(i32, if (big) 16 else 6);
    const ay = @divFloor(a.y, 16) - @as(i32, if (a.kind == 10) 10 else 8);
    const ax = @divFloor(a.x, 16) + @as(i32, if (a.kind == 19) 4 else 8);
    const radius: i32 = if (a.kind == 10) 8 else 6;
    return @abs(arenaDelta(@divFloor(p.x, 16) + 8, ax)) <= @as(u32, @intCast(6 + radius)) and
        @abs(py - ay) <= @as(u32, @intCast(@as(i32, if (big) 12 else 6) + radius));
}

pub fn powInset(used: u8) i32 {
    return switch (used) {
        0 => 1,
        1 => 4,
        else => 6,
    };
}

fn faster(speed: i32) i32 {
    return if (speed < 10) 10 else if (speed < 12) 12 else 16;
}

fn wrap(x: i32) i32 {
    return @mod(x + 16 * 16, 256 * 16) - 16 * 16;
}

fn overlapArena(x: i32, w: i32, y: i32, h: i32) bool {
    return overlap(x, w, y, h) or
        overlap(x + 256 * 16, w, y, h) or
        overlap(x - 256 * 16, w, y, h);
}

fn overlap(x: i32, w: i32, y: i32, h: i32) bool {
    return x < y + h and x + w > y;
}
