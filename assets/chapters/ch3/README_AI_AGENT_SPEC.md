# 2D Pixel Stickman Sky-Cloud Labyrinth — Complete Asset & Level Pack

## Directory Contents
- `backgrounds/sky_backdrop_2304x1344.png` — Full-resolution sunlit cumulus sky backdrop (`72x42` tiles @ `32px`).
- `backgrounds/parallax_clouds_1152x672.png` — Half-resolution parallax scrolling cloud layer.
- `tileset/cloud_labyrinth_tileset.png` — Master `256x128` tileset spritesheet (`8 cols x 4 rows`, IDs `1..28`).
- `tileset/cloud_labyrinth_tileset.tsx` — Tiled Map Editor XML tileset definition.
- `sprites/tiles/tile_01..28.png` — Individual `32x32` PNG tiles (16 4-bit autotiled cloud-ice blocks, 3 ladder tiles, cracked crumbling block, secret false wall, one-way cloud, ice spikes, bounce pad, 3 locked gates, caged exit ladder).
- `sprites/entities/` — Individual sprites for Keys (`1..3`), Flags (`Start`, `Checkpoint Blue`, `Checkpoint Emerald`), and `Exit Door` (`Locked` & `Open`, `32x48`).
- `sprites/stickman/` — 8 individual `32x32` stickman animation frames (`idle0-1`, `run0-3`, `jump`, `climb`) + packed `stickman_spritesheet_256x32.png`.
- `map_data/map_impossible_labyrinth.json` — Complete multi-layer tilemap arrays, entity coordinates, gate bindings, secret wall triggers, and physics constants.
- `map_data/map_impossible_labyrinth.tmx` — Ready-to-open Tiled Map Editor `.tmx` file.
- `map_data/map_impossible_labyrinth_ascii.txt` — Human-readable `72x42` ASCII grid.
- `previews/map_full_render_2304x1344.png` — Full visual composite preview of the built map.
- `previews/map_annotated_solution_2304x1344.png` — Solution path overlay preview.

## Physics Constants (Required for 100% Reachability)
- `TILE_SIZE = 32 px`
- `HITBOX = 18 x 28 px` (bottom-aligned)
- `GRAVITY = 1400 px/s^2`
- `RUN_SPEED = 220 px/s`
- `JUMP_VELOCITY = -520 px/s` (`3.01` tiles max jump height)
- `BOUNCE_PAD_VELOCITY = -780 px/s` (`6.8` tiles launch height)
- `LADDER_SPEED = 160 px/s`
