//! Native battle simulation. Positions/velocities use sixteenth-pixel units.
const std = @import("std");
pub const tick_rate = 60;
pub const tick_hz: f64 = 60.09881389744051;
pub const Phase = enum { title, ready, playing, paused, round_end, match_end, help };
pub const Sound = enum { jump, bump, kick, coin, hurt, pow, power, win, select, skid };
pub const Input = struct { left: bool = false, right: bool = false, jump: bool = false, run: bool = false, down: bool = false };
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
    bot: bool = false,
    menu: u8 = 0,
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
            .paused => g.phase = g.previous_phase,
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
        } else if (g.phase == .playing or g.phase == .ready) {
            g.previous_phase = g.phase;
            g.phase = .paused;
        }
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
    pub fn update(g: *Game, raw: [2]Input) void {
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
                    if (g.phase == .match_end and g.tick & 7 == 0) g.result_palette_flip = !g.result_palette_flip;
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
        var inputs = raw;
        if (g.bot) inputs[1] = g.botInput(1);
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
            if (pixel_y >= top and pixel_y < top + 8 * 16 and overlapArena(p.x + 4 * 16, 8 * 16, plat.x * 16, plat.w * 16)) {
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
        const cap: i32 = if (control.run) (if (dir < 0) (if (p.big) @as(i32, 28) else 23) else (if (p.big) @as(i32, 29) else 24)) else (if (dir < 0) (if (p.big) @as(i32, 12) else 14) else (if (p.big) @as(i32, 14) else 12));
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
        p.skidding = p.ground and !p.crouch and @as(i32, if (p.facing_left) -1 else 1) * p.vx < 0 and p.stun == 0;
        if (p.skidding and !was_skidding) g.sound(.skid);
        if (p.skidding and g.tick % 4 == 0) {
            for (&g.dust) |*d| if (d.life == 0) {
                d.* = .{ .x = p.x + 8 * 16, .y = p.y - 8 * 16, .life = 19 };
                break;
            };
        }
        const duck_jump = p.ground and p.crouch and control.jump and !p.last_jump and p.stun == 0;
        if (p.stun == 0 and p.ground and control.jump and !p.last_jump) {
            const jump_table = [_]i32{ -66, -66, -66, -66, -66, -66, -66, -54, -56, -58, -60, -62, -64, -66 };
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
                if (plat.y != @divFloor(sample, 16) * 16 or !overlapArena(p.x + 8 * 16, 1, plat.x * 16, plat.w * 16)) continue;
                p.ceiling_hit = true;
                const tile_x = @mod(@divFloor(@divFloor(p.x, 16) + 8, 16) * 16, 256);
                var exists = false;
                for (g.bumps) |block| if (block.timer > 0 and block.x == tile_x and block.y == plat.y) {
                    exists = true;
                };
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
        if (g.pow_uses == 3 and g.pow_respawn == 0 and y == g.pow_block_y and g.bump_x >= g.pow_block_x and g.bump_x < g.pow_block_x + 16) {
            g.pow_respawn = 24;
            g.sound(.power);
        }
        for (&g.actors) |*a| {
            if (!a.active or a.inPipe() or a.collectible() or a.fire() or a.state == .dead or a.vy < 0) continue;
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
            p.bounce_vx = if (left and right) (if (@mod(px, 16) & 8 == 0) @as(i32, 4) else -4) else if (left) @as(i32, 8) else -8;
        }
    }
    pub fn hitPow(g: *Game) void {
        if (g.pow_uses >= 3) return;
        g.pow_uses += 1;
        if (g.pow_uses == 3) g.choosePowBlock();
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
            a.* = .{ .active = true, .kind = kind, .x = if (right_pipe) 224 * 16 else 16 * 16, .y = 48 * 16, .vx = if (right_pipe) -speed else speed, .speed = speed, .facing_left = right_pipe, .pipe_timer = if (kind >= 16) 16 else 48 };
            return a;
        }
        return null;
    }
    fn choosePipe(g: *Game) bool {
        const right = g.pipe_age[0] < g.pipe_age[1];
        g.pipe_age[@intFromBool(right)] = 0;
        return right;
    }
    fn battleActor(g: *Game, kind: u8) ?*Actor {
        const first: usize = if (kind == 10) 11 else if (kind >= 16) 7 else if (kind >= 4) 5 else 0;
        const last: usize = if (kind == 10) 11 else if (kind >= 16) 8 else if (kind >= 4) 6 else 3;
        var slot = last + 1;
        while (slot > first) {
            slot -= 1;
            const a = &g.actors[slot];
            if (a.active) continue;
            const right = g.choosePipe();
            const speed: i32 = if (kind >= 16) 16 else 6;
            a.* = .{ .active = true, .kind = kind, .x = @as(i32, if (right) 224 else 16) * 16, .y = 48 * 16, .vx = if (right) -speed else speed, .speed = speed, .facing_left = right, .pipe_timer = if (kind >= 16) 16 else 48 };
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
    fn spawn(g: *Game) void {
        if (g.spawn_clock % 256 == 0) {
            const sequence = [_]u8{ 0, 0, 3, 0, 0, 0, 0, 0, 3, 2, 0, 2, 2, 2, 3, 2, 2, 2, 0, 1, 3, 1, 0, 1, 1, 1, 3, 1, 1, 1, 2, 1, 3, 2, 1, 2, 1, 2, 3, 0, 1, 2, 1, 2, 3, 1, 2, 1, 0, 1, 2, 3, 0, 1 };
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
                    if (g.battleActor(if (mystery) 17 else 16) != null) g.mushroom_odds = if (mystery) 1 else g.mushroom_odds +| 1;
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
    fn actorSlot(g: *const Game, a: *const Actor) usize {
        return (@intFromPtr(a) - @intFromPtr(&g.actors[0])) / @sizeOf(Actor);
    }
    fn actorFloor(a: *Actor) void {
        a.ground = false;
        if (a.vy < 0) return;
        for (platforms) |plat| {
            const pixel_y = @divFloor(a.y, 16);
            if (pixel_y >= plat.y and pixel_y < plat.y + 6 and (overlapArena((@divFloor(a.x, 16) + 4) * 16, 1, plat.x * 16, plat.w * 16) or overlapArena((@divFloor(a.x, 16) + 12) * 16, 1, plat.x * 16, plat.w * 16))) {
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
            if (a.collectible()) {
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
        a.turn_wait = if (a.kind == 2) crab[a.turn_phase] else if (a.kind == 0) spiny[a.turn_phase] else 8;
    }
    fn pairContacts(g: *Game, a: *Actor) void {
        const slot = g.actorSlot(a);
        if (slot == 0 or (slot + g.tick) & 1 == 0 or a.inPipe() or a.turning or a.contact_lock > 0) return;
        var n = slot;
        while (n > 0) {
            n -= 1;
            const other = &g.actors[n];
            if (!other.active or other.state == .dead or other.kind == 7 or other.kind == 8 or other.inPipe() or other.turning) continue;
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
    fn moveActor(g: *Game, a: *Actor) void {
        a.age +%= 1;
        const slot = g.actorSlot(a);
        if (a.pickup_timer > 0) {
            pickupTick(a);
            return;
        }
        if (a.state == .dead) {
            if (@divFloor(a.y, 16) - 16 >= 224) {
                const right = g.choosePipe();
                a.* = .{ .active = true, .kind = 19, .x = @as(i32, if (right) 224 else 16) * 16, .y = 48 * 16, .vx = if (right) -10 else 10, .speed = 10, .facing_left = right, .pipe_timer = 32 };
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
                a.speed = if (a.kind == 10) (if (a.koopa_cycle == 0) 24 else faster(@intCast(@abs(a.saved_vx)))) else faster(a.speed);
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
                    a.x = wrap(a.x + (if (a.pipe_timer > 0) @as(i32, if (a.vx < 0) -6 else 6) else a.vx));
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
                    const vx: i32 = if (a.pipe_timer > 0) (if (a.facing_left) @as(i32, -6) else 6) else a.vx;
                    a.x = wrap(a.x + vx);
                    a.y += a.vy;
                    if (a.vy < 64) a.vy += 2;
                }
                actorFloor(a);
                if (a.ground and a.saved_vx != 0) {
                    a.vx = a.saved_vx;
                    a.saved_vx = 0;
                }
                if (!was_turning and a.state == .walking and a.ground) a.anim +%= 1 + @as(u32, @intFromBool(a.kind == 2)) + @as(u32, @intFromBool(a.hits > 0 or a.speed > 6)) + @as(u32, @intFromBool(a.pipe_timer > 0));
                if (!a.ground and a.state == .walking and a.kind < 7) a.anim = 0;
                if (a.kind == 19) a.anim +%= 1;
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
            } else if (a.kind == 10 and p.vy >= 0 and @divFloor(p.y, 16) - 12 < @divFloor(a.y, 16) - 16) {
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
    fn playerContact(g: *Game) void {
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
        if (@abs(arenaDelta(ax, bx)) > 12 or @abs(arenaDelta(ac, bc)) > @as(u32, @intCast(ry))) return;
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
            g.star(@mod(ax + @as(i32, if (ax < bx) 8 else -8), 256) * 16, @mod(ay + @as(i32, if (a.big and b.big) 8 else 20), 256) * 16);
        }
    }
    fn star(g: *Game, x: i32, y: i32) void {
        for (&g.particles) |*p| if (p.life == 0) {
            p.* = .{ .x = x, .y = y, .life = 19 };
            return;
        };
    }
    pub fn botInput(g: *const Game, i: usize) Input {
        const p = g.players[i];
        var tx: i32 = 128 * 16;
        var ty: i32 = 96 * 16;
        var best: i32 = 100000;
        for (g.actors) |a| {
            if (!a.active or a.state == .dead or a.fire()) continue;
            const score = @as(i32, @intCast(@abs(p.x - a.x) + @abs(p.y - a.y))) - (if (a.kind == 19) @as(i32, 2000) else if (a.state == .flipped) @as(i32, 1200) else 0);
            if (score < best) {
                best = score;
                tx = a.x;
                ty = a.y;
            }
        }
        if (ty < p.y - 16 * 16 and p.y >= 208 * 16) tx = 128 * 16;
        const dx = tx - p.x;
        return .{ .left = dx < -5 * 16, .right = dx > 5 * 16, .run = true, .jump = (ty < p.y or g.tick % 150 < 50) and g.tick % 60 < 40 };
    }
};
// $26:D4E3 probes the two feet after movement, before POW's later actor pass.
fn playerFloorProbe(p: Player) bool {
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
    return @abs(arenaDelta(ax, bx)) <= @as(u32, @intCast(ar + br)) and @abs(ay - by) <= @as(u32, @intCast(ar + br));
}
fn playerTouches(p: Player, a: Actor) bool {
    const big = p.big and !p.crouch;
    const py = @divFloor(p.y, 16) - @as(i32, if (big) 16 else 6);
    const ay = @divFloor(a.y, 16) - @as(i32, if (a.kind == 10) 10 else 8);
    const ax = @divFloor(a.x, 16) + @as(i32, if (a.kind == 19) 4 else 8);
    const radius: i32 = if (a.kind == 10) 8 else 6;
    return @abs(arenaDelta(@divFloor(p.x, 16) + 8, ax)) <= @as(u32, @intCast(6 + radius)) and @abs(py - ay) <= @as(u32, @intCast(@as(i32, if (big) 12 else 6) + radius));
}
fn powInset(used: u8) i32 {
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
    return overlap(x, w, y, h) or overlap(x + 256 * 16, w, y, h) or overlap(x - 256 * 16, w, y, h);
}

fn overlap(x: i32, w: i32, y: i32, h: i32) bool {
    return x < y + h and x + w > y;
}

test "POW flips grounded enemies and expires after three hits" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    const a = g.addActor(0, false).?;
    a.pipe_timer = 0;
    a.age = 40;
    a.ground = true;
    g.hitPow();
    try std.testing.expectEqual(State.flipped, a.state);
    g.hitPow();
    g.hitPow();
    g.hitPow();
    try std.testing.expectEqual(@as(u8, 3), g.pow_uses);
}
test "defeating an enemy queues a pipe coin, collecting five wins a round" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.tick = 1; // Next contact pass checks slot zero.
    g.players[0].x = 64 * 16;
    g.players[0].coins = 4;
    const a = g.addActor(19, false).?;
    a.x = 64 * 16;
    a.y = 160 * 16;
    a.pipe_timer = 0;
    a.age = 50;
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u8, 5), g.players[0].coins);
    try std.testing.expectEqual(Phase.round_end, g.phase);
    try std.testing.expectEqual(@as(u8, 1), g.wins[0]);
}
test "large players shrink, small players lose; five round wins end match" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.tick = 1; // Next contact pass checks slot zero.
    const a = g.addActor(0, false).?;
    a.pipe_timer = 0;
    a.age = 50;
    a.x = g.players[0].x;
    a.y = g.players[0].y;
    g.update(.{ .{}, .{} });
    try std.testing.expect(!g.players[0].big);
    g.players[0].invincible = 0;
    g.wins[1] = 4;
    g.update(.{ .{}, .{} }); // Player contacts alternate by slot/frame.
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(Phase.match_end, g.phase);
}
test "jump reaches underside of lower platform and horizontal movement wraps" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.players[0].x = 40 * 16;
    g.players[0].y = 208 * 16;
    for (0..60) |_| g.update(.{ .{ .jump = true }, .{} });
    try std.testing.expect(g.bump_y == 160);
    g.players[0].x = 255 * 16;
    g.players[0].vx = 29;
    for (0..20) |_| g.update(.{ .{ .right = true, .run = true }, .{} });
    try std.testing.expect(g.players[0].x < 100 * 16);
}
test "pause freezes simulation and deterministic soak stays bounded" {
    var a: Game = .{};
    var b: Game = .{};
    a.start();
    b.start();
    for (0..18000) |_| {
        const inputs = [2]Input{ a.botInput(0), a.botInput(1) };
        a.update(inputs);
        b.update(inputs);
        if (a.phase == .round_end) {
            a.timer = 0;
            b.timer = 0;
            a.activate();
            b.activate();
        }
        if (a.phase == .match_end) {
            a.start();
            b.start();
        }
    }
    try std.testing.expectEqual(a.players, b.players);
    try std.testing.expectEqual(a.actors, b.actors);
    a.phase = .playing;
    a.pause();
    const tick = a.tick;
    a.update(.{ .{ .right = true }, .{} });
    try std.testing.expectEqual(tick, a.tick);
}

test "enemies emerge from pipes and remain on arena floors" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    for (0..1200) |_| {
        g.players[0].invincible = 60000;
        g.players[1].invincible = 60000;
        g.update(.{ .{}, .{} });
    }
    var count: usize = 0;
    for (g.actors) |a| if (a.active) {
        count += 1;
        try std.testing.expect(a.y <= 208 * 16);
    };
    try std.testing.expect(count >= 3);
}

test "a floor bump then contact defeats a spiny and emits a pipe coin" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.tick = 1; // Next contact pass checks slot zero.
    const a = g.addActor(0, false).?;
    a.pipe_timer = 0;
    a.age = 80;
    a.x = 64 * 16;
    a.y = 160 * 16;
    a.ground = true;
    g.bump(72 * 16, 160);
    try std.testing.expectEqual(State.flipped, a.state);
    g.players[0].x = 64 * 16;
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.dead, a.state);
    try std.testing.expectEqual(@as(u32, 1), g.defeated);
    var found = false;
    for (0..60) |_| {
        g.update(.{ .{}, .{} });
        for (g.actors) |obj| if (obj.active and obj.kind == 19) {
            found = true;
        };
    }
    try std.testing.expect(found);
    try std.testing.expectEqual(@as(u8, 0), g.players[0].coins);
}

test "crab requires two bumps and mystery mushroom swaps unequal sizes" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.tick = 1; // Next contact pass checks slot zero.
    const a = g.addActor(2, false).?;
    a.pipe_timer = 0;
    a.age = 80;
    a.x = 64 * 16;
    a.y = 160 * 16;
    a.ground = true;
    g.bump(72 * 16, 160);
    try std.testing.expectEqual(State.walking, a.state);
    a.vy = 0; // The second hit occurs after landing.
    a.ground = true;
    g.bump(72 * 16, 160);
    try std.testing.expectEqual(State.flipped, a.state);
    a.active = false;
    g.players[0].big = false;
    const mushroom = g.addActor(17, false).?;
    mushroom.pipe_timer = 0;
    mushroom.age = 80;
    mushroom.x = 64 * 16;
    mushroom.y = 160 * 16;
    g.update(.{ .{}, .{} });
    try std.testing.expect(g.players[0].big);
    try std.testing.expect(!g.players[1].big);
}

test "Koopa stomp produces upright shell, and kicks bump enemies without coins" {
    var g: Game = .{ .phase = .playing };
    const koopa = g.addActor(10, false).?;
    try std.testing.expectEqual(@as(usize, 11), g.actorSlot(koopa));
    koopa.pipe_timer = 0;
    koopa.x = 64 * 16;
    koopa.y = 160 * 16;
    g.players[0].y = 147 * 16;
    g.players[0].vy = 5;
    g.players[0].ground = false;
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.flipped, koopa.state);
    try std.testing.expect(koopa.shell_upright);
    try std.testing.expectEqual(@as(u8, 16), koopa.stomp_grace);
    g.players[0].x = 200 * 16;
    for (0..16) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.flipped, koopa.state);
    g.tick = 0;
    g.players[0].x = koopa.x;
    g.players[0].y = koopa.y;
    g.players[0].vy = 0;
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.shell, koopa.state);
    try std.testing.expect(koopa.shell_upright);
    const spiny = g.addActor(0, false).?;
    spiny.pipe_timer = 0;
    spiny.x = koopa.x + (if (koopa.vx > 0) @as(i32, 10) else -10) * 16;
    spiny.y = koopa.y;
    spiny.ground = true;
    g.tick = 1; // Shell slot 11 resolves pairs on the next frame.
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.walking, spiny.state);
    try std.testing.expect(spiny.vy < 0);
    try std.testing.expectEqual(@as(u32, 0), g.defeated);
    try std.testing.expectEqual(@as(u8, 0), g.pending_coins);
}

test "ROM cadence: first caption 232 ticks, first spawn 256, pipes 48" {
    var g: Game = .{};
    g.start();
    try std.testing.expectEqual(@as(u16, 232), g.timer);
    for (0..255) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u32, 0), g.spawned);
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u32, 1), g.spawned);
    try std.testing.expectEqual(@as(u8, 48), g.actors[3].pipe_timer);
    const x = g.actors[3].x;
    for (0..48) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u8, 0), g.actors[3].pipe_timer);
    try std.testing.expectEqual(@as(u32, 48 * 6), @as(u32, @intCast(@abs(g.actors[3].x - x))));
    g.round = 2;
    g.nextRound();
    try std.testing.expectEqual(@as(u16, 136), g.timer);
}
test "ROM recovery: 255 half-rate counts, then next speed tier" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    const a = g.addActor(0, false).?;
    a.pipe_timer = 0;
    a.x = 100 * 16;
    a.y = 96 * 16;
    a.ground = true;
    g.bump(108 * 16, 96);
    try std.testing.expectEqual(@as(u16, 510), a.timer);
    g.players[0].invincible = 60000;
    g.players[1].invincible = 60000;
    for (0..509) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.flipped, a.state);
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.walking, a.state);
    try std.testing.expectEqual(@as(i32, 10), a.speed);
}
test "POW waits for its hidden platform block and rebuilds in three eight-frame steps" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.hitPow();
    g.hitPow();
    g.hitPow();
    for (0..1000) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u8, 3), g.pow_uses);
    try std.testing.expectEqual(@as(u16, 0), g.pow_respawn);
    g.bump((g.pow_block_x + 8) * 16, g.pow_block_y);
    try std.testing.expectEqual(@as(u16, 24), g.pow_respawn);
    for (0..8) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u8, 2), g.pow_uses);
    for (0..16) |_| g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(u8, 0), g.pow_uses);
}
test "head collision stalls before falling and a fourth Koopa stomp does not award a coin" {
    var g: Game = .{};
    g.start();
    g.phase = .playing;
    g.players[0].x = 48 * 16;
    g.players[0].y = 208 * 16;
    for (0..30) |_| {
        g.update(.{ .{ .jump = true }, .{} });
        if (g.players[0].ceiling_pause > 1) break;
    }
    try std.testing.expect(g.players[0].ceiling_pause > 1);
    const y = g.players[0].y;
    g.update(.{ .{ .jump = true }, .{} });
    try std.testing.expectEqual(y, g.players[0].y);
    g.players[0].ceiling_pause = 0;
    g.players[0].y = 160 * 16;
    const a = g.addActor(10, false).?;
    a.pipe_timer = 0;
    a.x = g.players[0].x;
    a.y = 160 * 16;
    a.state = .flipped;
    a.timer = 300;
    a.hits = 4;
    g.tick = 0;
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(State.shell, a.state);
    try std.testing.expectEqual(@as(u8, 0), g.pending_coins);
}

test "240 observed ROM frames agree on position and velocity" {
    const reference = @import("fixtures/rom_reference.zig");
    for (reference.traces, 0..) |trace, i| {
        var g: Game = .{};
        g.start();
        g.phase = .playing;
        for (trace) |expected| {
            g.update(.{ .{ .right = i != 2, .run = i == 1, .jump = i == 2 }, .{} });
            const p = g.players[0];
            try std.testing.expectEqual(expected, [4]i32{ @divFloor(p.x, 16), @divFloor(p.y, 16) - 32, p.vx, p.vy });
        }
    }
}

test "all 732 observed POW contacts agree for both sizes and three charges" {
    for (@import("fixtures/pow_reference.zig").cases) |row| {
        var g: Game = .{ .phase = .playing, .pow_uses = row.used };
        g.players[0] = .{ .x = 120 * 16, .y = (row.top + 32) * 16, .vy = row.vy, .big = row.big, .ground = false, .last_jump = true };
        g.update(.{ .{ .jump = row.vy < 0 }, .{} });
        const p = g.players[0];
        try std.testing.expectEqual(row.hit, g.pow_uses != row.used);
        try std.testing.expectEqual(row.ground, p.pow_ground);
        try std.testing.expectEqual(row.after_top, @divFloor(p.y, 16) - 32);
        try std.testing.expectEqual(row.after_vy, p.vy);
    }
}

test "POW supports jumping at each size and rejects contacts beyond its narrow edge" {
    try std.testing.expectEqual(PowContact.standing, powInteraction(.{ .x = 120 * 16, .y = 156 * 16, .big = true, .crouch = true, .vy = 16 }, 2));
    for (0..3) |used| {
        var g: Game = .{ .phase = .playing, .pow_uses = @intCast(used) };
        g.players[0] = .{ .x = 120 * 16, .y = (152 + powInset(@intCast(used))) * 16, .pow_ground = true, .pow_inset = powInset(@intCast(used)), .last_jump = false };
        g.update(.{ .{ .jump = true }, .{} });
        try std.testing.expect(g.players[0].vy < 0);
        var p = g.players[0];
        p.x = 133 * 16;
        p.y = 187 * 16;
        p.vy = -16;
        try std.testing.expectEqual(PowContact.none, powInteraction(p, @intCast(used)));
    }
}

test "players pass bottom pipes and pipe occupants resist damage bumps and POW" {
    var g: Game = .{ .phase = .playing };
    g.players[0] = .{ .x = 216 * 16, .y = 208 * 16, .vx = 29 };
    for (0..16) |_| g.update(.{ .{ .right = true, .run = true }, .{} });
    try std.testing.expectEqual(@as(i32, 245 * 16), @mod(g.players[0].x, 256 * 16));
    const a = g.addActor(0, false).?;
    a.x = g.players[0].x;
    a.y = 208 * 16;
    a.ground = true;
    a.pipe_timer = 1;
    g.bump(a.x + 8 * 16, 208);
    g.hitPow();
    try std.testing.expectEqual(State.walking, a.state);
    g.players[0].stun = 0;
    g.update(.{ .{}, .{} });
    try std.testing.expect(g.players[0].big);
    // A shell cannot defeat another enemy while its pipe timer is active.
    try std.testing.expectEqual(@as(u8, 0), a.pipe_timer);
    a.x = 64 * 16;
    a.y = 160 * 16;
    const shell = g.addActor(10, false).?;
    shell.pipe_timer = 0;
    shell.state = .shell;
    shell.x = a.x;
    shell.y = a.y;
    shell.vx = 32;
    g.moveActor(shell);
    try std.testing.expectEqual(State.walking, a.state);
}

test "two block bumps retain complete independent trajectories" {
    var g: Game = .{ .phase = .playing };
    g.bump(72 * 16, 96);
    g.bump(184 * 16, 96);
    try std.testing.expectEqual(@as(i32, 64), g.bumps[0].x);
    try std.testing.expectEqual(@as(i32, 176), g.bumps[1].x);
    const observed = [_]i32{ 2, 4, 6, 7, 7, 8, 8, 8, 7, 6, 5, 4, 2 };
    for (observed, 0..) |lift, tick| {
        try std.testing.expectEqual(lift, g.bumps[0].lift());
        try std.testing.expectEqual(lift, g.bumps[1].lift());
        try std.testing.expectEqual(@as(u8, @intCast(13 - tick)), g.bumps[0].timer);
        g.update(.{ .{}, .{} });
    }
    try std.testing.expectEqual(@as(u8, 0), g.bumps[0].timer);
}

test "skidding creates stationary four phase dust and normal walking does not" {
    var g: Game = .{ .phase = .playing, .tick = 3 };
    g.players[0].vx = 29;
    g.update(.{ .{ .left = true }, .{} });
    try std.testing.expect(g.players[0].skidding);
    try std.testing.expectEqual(@as(u8, 19), g.dust[0].life);
    const x = g.dust[0].x;
    const y = g.dust[0].y;
    for (0..20) |_| g.update(.{ .{ .right = true }, .{} });
    try std.testing.expectEqual(@as(u8, 0), g.dust[0].life);
    try std.testing.expectEqual(x, g.dust[0].x);
    try std.testing.expectEqual(y, g.dust[0].y);
}

test "duck jump agrees with eight observed cartridge frames and retains its pose in air" {
    var g: Game = .{ .phase = .playing };
    const observed = [_][2]i32{ .{ 123, -61 }, .{ 120, -59 }, .{ 116, -57 }, .{ 112, -55 }, .{ 109, -53 }, .{ 106, -51 }, .{ 102, -49 }, .{ 99, -47 } };
    for (observed) |row| {
        g.update(.{ .{ .down = true, .jump = true }, .{} });
        try std.testing.expectEqual(row, [2]i32{ @divFloor(g.players[0].y, 16) - 32, g.players[0].vy });
        try std.testing.expect(g.players[0].crouch);
    }
    g.update(.{ .{ .jump = true }, .{} });
    try std.testing.expect(g.players[0].crouch);
}

fn cartridgeState(a: Actor) i32 {
    return if (!a.active) 0 else switch (a.state) {
        .walking => 1,
        .flipped => 2,
        .dead => 3,
        .shell => 4,
    };
}
fn observedActor(a: Actor) [6]i32 {
    return .{ cartridgeState(a), @mod(@divFloor(a.x, 16), 256), @divFloor(a.y, 16) - 16, a.vx, a.vy, a.pipe_timer };
}
test "Fighter Fly agrees with all 160 observed hop frames" {
    const reference = @import("fixtures/round_reference.zig");
    var g: Game = .{ .phase = .playing, .tick = reference.initial_frame };
    g.actors[0] = .{ .active = true, .kind = 3, .x = 112 * 16, .y = 96 * 16, .vx = 6, .pipe_timer = 0, .ground = true };
    for (reference.fly, 0..) |row, tick| {
        g.spawn_clock = 0;
        g.update(.{ .{}, .{} });
        const a = g.actors[0];
        const actual = [5]i32{ @divFloor(a.x, 16), @divFloor(a.y, 16) - 16, a.vx, a.vy, a.hop_wait };
        if (!std.mem.eql(i32, &row, &actual)) std.debug.print("fly frame {d}\n", .{tick});
        try std.testing.expectEqual(row, actual);
    }
}
test "twelve full pipe return traces retain original position velocity timer and state" {
    const reference = @import("fixtures/round_reference.zig");
    for (reference.pipes) |trace| {
        var g: Game = .{ .phase = .playing, .tick = reference.initial_frame, .pipe_age = reference.pipe_age };
        const speed: i32 = if (trace.fast) 32 else 6;
        g.actors[0] = .{ .active = true, .kind = trace.kind, .x = @as(i32, if (trace.right) 208 else 78) * 16, .y = 208 * 16, .vx = if (trace.right) speed else -speed, .facing_left = !trace.right, .pipe_timer = 0, .ground = true, .state = if (trace.state == 4) .shell else .walking };
        for (&g.players) |*p| p.invincible = 60000;
        for (trace.rows, 0..) |row, tick| {
            g.spawn_clock = 0;
            g.update(.{ .{}, .{} });
            const actual = observedActor(g.actors[0]);
            if (!std.mem.eql(i32, &row, &actual)) std.debug.print("pipe kind {d} state {d} right {} fast {} frame {d}\n", .{ trace.kind, trace.state, trace.right, trace.fast, tick });
            try std.testing.expectEqual(row, actual);
        }
    }
}
test "sixteen original enemy pairs agree over twelve consecutive frames" {
    const reference = @import("fixtures/round_reference.zig");
    for (reference.pairs) |trace| {
        var g: Game = .{ .phase = .playing, .tick = reference.initial_frame };
        g.actors[0] = .{ .active = true, .kind = trace.kind, .x = 116 * 16, .y = 96 * 16, .vx = -6, .facing_left = true, .pipe_timer = 0, .ground = true, .state = if (trace.flipped) .flipped else .walking, .timer = if (trace.flipped) 200 else 0 };
        g.actors[1] = .{ .active = true, .kind = if (trace.shell) 10 else 0, .x = 104 * 16, .y = 96 * 16, .vx = if (trace.shell) 32 else 6, .pipe_timer = 0, .ground = true, .state = if (trace.shell) .shell else .walking };
        for (&g.players) |*p| p.invincible = 60000;
        for (trace.rows, 0..) |row, tick| {
            g.spawn_clock = 0;
            g.update(.{ .{}, .{} });
            var actual: [16]i32 = undefined;
            for (0..2) |n| {
                const a = g.actors[n];
                const values = [8]i32{ cartridgeState(a), @divFloor(a.x, 16), @divFloor(a.y, 16) - 16, a.vx, a.vy, a.pair_cooldown, a.contact_lock, @intFromBool(a.turning) };
                @memcpy(actual[n * 8 ..][0..8], &values);
            }
            if (!std.mem.eql(i32, &row, &actual)) std.debug.print("pair kind {d} shell {} flipped {} frame {d}\n", .{ trace.kind, trace.shell, trace.flipped, tick });
            try std.testing.expectEqual(row, actual);
        }
        try std.testing.expectEqual(@as(u32, 0), g.defeated);
        try std.testing.expectEqual(@as(u8, 0), g.pending_coins);
    }
}
test "player death agrees with 169 observed frames including freeze flight and exit delay" {
    const reference = @import("fixtures/round_reference.zig");
    var g: Game = .{ .phase = .playing };
    g.killPlayer(0);
    for (reference.death, 0..) |row, tick| {
        if (tick > 0) g.update(.{ .{}, .{} });
        const p = g.players[0];
        const actual = [4]i32{ if (p.gone) 0 else 2, @divFloor(p.y, 16) - 32, p.vy, p.death_delay };
        if (!std.mem.eql(i32, &row, &actual)) std.debug.print("death frame {d}\n", .{tick});
        try std.testing.expectEqual(row, actual);
    }
    try std.testing.expectEqual(@as(u16, 16), g.timer);
}
test "floor bump and POW bounce match the original player traces" {
    const reference = @import("fixtures/round_reference.zig");
    for (0..2) |mode| {
        var g: Game = .{ .phase = .playing };
        const trace = if (mode == 0) &reference.floor_bounce else &reference.pow_bounce;
        if (mode == 0) g.players[1] = .{ .x = 64 * 16, .y = 208 * 16 } else g.pow_timer = 16;
        for (trace, 0..) |row, tick| {
            g.update(.{ .{}, .{ .jump = mode == 0 } });
            const p = g.players[0];
            const actual = [5]i32{ @divFloor(p.x, 16), @divFloor(p.y, 16) - 32, p.vx, p.vy, p.floor_stun };
            if (!std.mem.eql(i32, &row, &actual)) std.debug.print("bounce mode {d} frame {d}\n", .{ mode, tick });
            try std.testing.expectEqual(row, actual);
        }
    }
}

test "five Koopa stomp recoveries agree on orientation and fourth-recovery speed" {
    const reference = @import("fixtures/round_reference.zig");
    var g: Game = .{ .phase = .playing };
    const a = g.addActor(10, false).?;
    for (reference.koopa_cycles) |row| {
        a.state = .walking;
        a.x = 112 * 16;
        a.y = 96 * 16;
        a.vy = 0;
        a.pipe_timer = 0;
        a.stomp_grace = 0;
        g.players[0] = .{ .x = 112 * 16, .y = 91 * 16, .vy = 5, .ground = false };
        g.tick = 114;
        g.update(.{ .{}, .{} });
        try std.testing.expectEqual(row[0], cartridgeState(a.*));
        try std.testing.expectEqual(row[1], @as(i32, if (a.shell_upright) 128 else 0));
        try std.testing.expectEqual(row[2], @as(i32, a.koopa_cycle));
        a.timer = 0;
        g.players[0] = .{ .x = 64 * 16, .invincible = 60000 };
        g.update(.{ .{}, .{} });
        try std.testing.expectEqual(row[3], cartridgeState(a.*));
        try std.testing.expectEqual(row[4], a.vx);
        try std.testing.expectEqual(row[5], @as(i32, a.koopa_cycle));
    }
    a.state = .walking;
    a.pipe_timer = 0;
    a.ground = true;
    a.vy = 0;
    g.hitPow();
    try std.testing.expectEqual(State.flipped, a.state);
    try std.testing.expect(!a.shell_upright);
}
test "all 41 observed floor-bump edge probes agree on knockback and stun" {
    const reference = @import("fixtures/round_reference.zig");
    for (reference.bounce_grid) |row| {
        var g: Game = .{ .phase = .playing };
        g.players[0].x = row[0] * 16;
        g.bump(72 * 16, 160);
        g.update(.{ .{}, .{} });
        const p = g.players[0];
        try std.testing.expectEqual([3]i32{ row[1], row[2], row[3] }, [3]i32{ p.vx, p.vy, p.floor_stun });
    }
}

test "battle slot pools retain coins below the reserved Koopa and stop full normal spawns" {
    var g: Game = .{ .phase = .playing, .spawn_clock = 256 };
    for (0..4) |slot| g.actors[slot] = .{ .active = true, .kind = 19 };
    g.spawn();
    try std.testing.expectEqual(@as(u32, 0), g.spawned);
    g.actors[3].active = false;
    g.spawn();
    try std.testing.expectEqual(@as(u32, 1), g.spawned);
    try std.testing.expectEqual(@as(u8, 0), g.actors[3].kind);
    const boo = g.battleActor(7).?;
    const item = g.battleActor(16).?;
    const koopa = g.battleActor(10).?;
    try std.testing.expectEqual(@as(usize, 6), g.actorSlot(boo));
    try std.testing.expectEqual(@as(usize, 8), g.actorSlot(item));
    try std.testing.expectEqual(@as(usize, 11), g.actorSlot(koopa));
    g.actors[0] = .{ .active = true, .kind = 0, .state = .dead, .y = 240 * 16 };
    g.moveActor(&g.actors[0]);
    try std.testing.expect(g.actors[0].active);
    try std.testing.expectEqual(@as(u8, 19), g.actors[0].kind);
    try std.testing.expectEqual(@as(u8, 32), g.actors[0].pipe_timer);
    try std.testing.expectEqual(@as(u8, 0), g.pending_coins);
}

fn pvpObserved(g: *const Game) [2][8]i32 {
    var result: [2][8]i32 = undefined;
    for (g.players, 0..) |p, n| result[n] = .{ @mod(@divFloor(p.x, 16), 256), @mod(@divFloor(p.y, 16) - 32, 256), p.vx, p.vy, p.floor_stun, if (p.facing_left) 2 else 1, @intFromBool(p.crouch), if (p.contact_ground or p.pow_ground) 4 else 0 };
    return result;
}
fn pvpInitial(spec: @import("fixtures/pvp_reference.zig").Initial) Game {
    return .{ .phase = .playing, .player_contact_cooldown = spec.cool, .players = .{
        .{ .x = spec.x0 * 16, .y = (spec.y0 + 32) * 16, .vx = spec.vx0, .vy = spec.vy0, .big = spec.big0, .crouch = spec.duck0, .ground = false, .invincible = spec.inv },
        .{ .x = spec.x1 * 16, .y = (spec.y1 + 32) * 16, .vx = spec.vx1, .vy = spec.vy1, .big = spec.big1, .crouch = spec.duck1, .ground = false, .invincible = spec.inv, .facing_left = true },
    } };
}
fn pvpExpected(raw: [2][8]i32) [2][8]i32 {
    var result = raw;
    for (&result) |*row| {
        row[6] = @intFromBool(row[6] != 0);
        row[7] &= 4;
    }
    return result;
}
test "945 original player contact cases agree after the player physics pass" {
    for (@import("fixtures/pvp_reference.zig").grid, 0..) |row, number| {
        var g = pvpInitial(row.initial);
        for (&g.players, 0..) |*p, n| {
            const pre = row.before.players[n];
            p.x = pre[0] * 16;
            p.y = (pre[1] + 32) * 16;
            p.vx = pre[2];
            p.vy = pre[3];
            p.floor_stun = @intCast(pre[4]);
            p.facing_left = pre[5] == 2;
            p.crouch = pre[6] != 0;
            p.ground = pre[7] & 4 != 0;
            p.contact_ground = playerFloorProbe(p.*);
            p.pow_ground = pre[7] & 4 != 0 and !p.contact_ground;
        }
        g.playerContact();
        const expected = pvpExpected(row.after.players);
        const actual = pvpObserved(&g);
        if (!std.meta.eql(expected, actual)) std.debug.print("PVP grid case {d}\n", .{number});
        try std.testing.expectEqual(expected, actual);
        try std.testing.expectEqual(row.after.cooldown, g.player_contact_cooldown);
    }
}
test "fourteen original forty-frame player-contact traces agree" {
    for (@import("fixtures/pvp_reference.zig").traces, 0..) |trace, number| {
        var g = pvpInitial(trace.initial);
        for (trace.frames, 0..) |row, tick| {
            g.update(.{ .{}, .{} });
            const expected = pvpExpected(row.players);
            const actual = pvpObserved(&g);
            if (!std.meta.eql(expected, actual)) std.debug.print("PVP trace {d} frame {d}\n", .{ number, tick });
            try std.testing.expectEqual(expected, actual);
            try std.testing.expectEqual(row.cooldown, g.player_contact_cooldown);
        }
    }
}
test "Koopa shells can be kicked during either player's temporary invincibility" {
    for (0..2) |player| for ([_]bool{ false, true }) |upright| {
        var g: Game = .{ .phase = .playing };
        const a = g.addActor(10, false).?;
        a.pipe_timer = 0;
        a.x = g.players[player].x;
        a.y = 160 * 16;
        a.state = .flipped;
        a.timer = 400;
        a.shell_upright = upright;
        g.players[player].invincible = 120;
        g.update(.{ .{}, .{} });
        try std.testing.expectEqual(State.shell, a.state);
        try std.testing.expectEqual(upright, a.shell_upright);
        try std.testing.expectEqual(@as(u8, @intCast(player)), a.owner);
        try std.testing.expect(g.players[player].invincible > 0);
    };
}

test "Continue preserves results during all sixteen exit frames and initializes afterward" {
    for ([_]Phase{ .round_end, .match_end }) |phase| {
        var g: Game = .{ .phase = phase, .timer = 1, .wins = .{ 5, 3 }, .round = 8 };
        g.activate();
        try std.testing.expectEqual(@as(u8, 0), g.result_exit);
        g.update(.{ .{}, .{} });
        g.activate();
        try std.testing.expectEqual(@as(u8, 17), g.result_exit);
        for (0..16) |frame| {
            g.update(.{ .{}, .{} });
            try std.testing.expectEqual(phase, g.phase);
            try std.testing.expectEqual(@as(u8, @intCast(16 - frame)), g.result_exit);
            try std.testing.expectEqual(@as(u16, 8), g.round);
            try std.testing.expectEqual([2]u8{ 5, 3 }, g.wins);
            g.activate(); // Held/repeated confirm cannot skip or restart the panels.
        }
        g.update(.{ .{}, .{} });
        try std.testing.expectEqual(Phase.ready, g.phase);
        try std.testing.expectEqual(@as(u16, if (phase == .match_end) 1 else 9), g.round);
        try std.testing.expectEqual(if (phase == .match_end) [2]u8{ 0, 0 } else [2]u8{ 5, 3 }, g.wins);
    }
}

test "enemy pipe spawns emit no sound and legitimate damage still emits hurt once" {
    var g: Game = .{ .phase = .playing, .spawn_clock = 256 };
    g.spawn();
    try std.testing.expectEqual(@as(u32, 1), g.spawned);
    try std.testing.expectEqual(@as(usize, 0), g.sound_count);
    for ([_]u8{ 0, 2, 3, 7, 10 }) |kind| {
        const a = g.addActor(kind, false).?;
        try std.testing.expectEqual(@as(usize, 0), g.sound_count);
        a.active = false;
    }
    g.actors = @splat(.{});
    const a = g.addActor(0, false).?;
    a.x = g.players[0].x;
    a.y = g.players[0].y;
    // A hidden enemy must not produce a damage sound, either.
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(usize, 0), g.sound_count);
    a.pipe_timer = 0;
    a.pipe_protected = false;
    a.x = g.players[0].x;
    a.y = g.players[0].y;
    g.update(.{ .{}, .{} });
    try std.testing.expectEqualSlices(Sound, &.{.hurt}, g.sounds[0..g.sound_count]);
    g.sound_count = 0;
    g.update(.{ .{}, .{} });
    try std.testing.expectEqual(@as(usize, 0), g.sound_count);
}
