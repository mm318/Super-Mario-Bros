# Super Mario Bros. 3 — Battle Game

Standalone title-screen Battle Game from Super Mario Bros. 3 (SNES), with local
two-player play or a match against a CPU opponent. Graphics and audio are embedded in
the executable; no ROM, emulator, or extraction step is needed.

![Super Mario Bros. 3 Battle Game screenshot](doc/screenshot.png "Super Mario Bros. 3 Battle Game screenshot")


## Usage

### Installation
```bash
git clone https://github.com/mm318/Super-Mario-Bros.git
```

### Build
All commands should be run from the newly downloaded `Super-Mario-Bros` directory.
Use Zig 0.17.1.

SDL 3.4.22 is built from the shared [SDL-zig](https://github.com/mm318/SDL-zig/tree/release-3.4.x) package,
pinned to a GitHub commit in `build.zig.zon`. The first build downloads its
sources; no system SDL installation is needed.

On Ubuntu, install the native build dependencies:
```bash
sudo apt install libxext-dev libgles-dev libglx-dev libpulse-dev
```

#### Targeting Native Desktop

To build:
```bash
zig build                   # for debug build
zig build -Doptimize=safe   # for release build
```

For convenience, to run:
```bash
zig build -Doptimize=safe run
```

#### Targeting Web Browser

First install the pinned Emscripten 7.0.5 SDK into `zig-pkg`:
```bash
zig build install-emsdk
```

To build:
```bash
zig build -Doptimize=debug -Dtarget=wasm32-emscripten   # for debug build
zig build -Doptimize=fast -Dtarget=wasm32-emscripten    # for release build (recommended)
```

For convenience, to run:
```bash
zig build -Doptimize=fast -Dtarget=wasm32-emscripten run
```

The web build is installed to `zig-out/web/index.html`.
Serve the whole `zig-out/web` directory over HTTP. The included
`coi-serviceworker.js` provides cross-origin isolation on localhost or HTTPS.

### Controls

| Action | Mario | Luigi | Gamepad |
| --- | --- | --- | --- |
| Move | F / H | Left / Right | D-pad / left stick |
| Jump | S | , | A or B |
| Run | A | M | X |
| Crouch | G | Down | D-pad down |

Enter/Start starts, advances rounds, and pauses; P or Escape also pause. The
pause menu offers Resume Game, Restart Game, and Exit to Main Menu: Up/Down
choose, Enter selects, Escape resumes, and no other key responds. On the
results screen, R restarts the match. F2 mutes. F11 toggles native fullscreen.

Bump platforms from underneath to overturn enemies, then touch them to kick
them away. Defeated enemies release pipe coins. Collect five coins or outlast
your opponent to win a round; five round wins win the match.

### The CPU opponent

Choose **1 Player vs CPU** to play Mario against a computer Luigi. It presses
the same five buttons you do and plays to win: it overturns and kicks enemies,
races you to coins and mushrooms, bumps the platform under you, stomps you, and
sends shells your way.

It plans about a second ahead by trying button sequences on copies of the game
(`src/bot.zig`), with travel times across the arena to judge what lies beyond
(`src/nav.zig`). It gets no inside information: arrivals from the pipes, the
buried POW block, and your buttons are hidden from it, and it takes 0.2 to 0.3
seconds to react to anything unexpected. After stunning you it eases off for
two seconds.

`Bot.reaction` is the simplest way to change the difficulty: 1 is quicker than
a person, 3 or 4 is more forgiving. `Tuning` holds its priorities.


### Develop

To format the source code:
```bash
zig fmt .
```

To run the battle-rule and rendering regression tests:
```bash
zig build test
```

Tests live in `tests/`; `tests/fixtures/` holds frozen cartridge observations.
Debug test builds are optimized, with safety checks on, because the CPU opponent
simulates far ahead. The CPU-versus-CPU smoke test saves a screenshot to
`zig-out/test-artifacts/`.

Growth/shrink choreography and some uncommon interactions remain simplified;
complete cartridge parity is not claimed. See [LICENSE](LICENSE) and
[third-party notices](THIRD_PARTY_NOTICES.md) for attribution and game-material rights.
