# Asset Inventory and Gameplay Mapping

Source: the supplied `Game backup folder/` (993 files). The originals stay untouched.
Godot ignores that folder through `Game backup folder/.gdignore`. Working copies live in
`assets/` so the project imports only what the game uses.

## Player (`Player/`)

| Asset | Detail | Use |
|---|---|---|
| `native_1x/idle` | 2 frames, 54x58, 4 fps | Idle animation |
| `native_1x/walk` | 6 frames, 10 fps | Walk animation |
| `native_1x/run` | 6 frames, 14 fps | Run animation (reserved) |
| `native_1x/jump` | 5 frames: anticipation, rise, apex, fall, land, 12 fps | Jump animation states |
| `native_1x/crouch` | 4 frames: enter, idle, walk 01, walk 02, 8 fps | Crouch stance |
| `native_1x/parts/golden_eagle_weapon.png` | 19x14 gun | Rotating gun, follows the mouse |
| `native_1x/Bullet image.png` | 2240x1120 art | Bullet visual, scaled to 0.006 |
| `animations_metadata.json` | pivot (18, 53), per-frame muzzle points | Pivot and muzzle alignment |

The metadata anchor is used directly: the sprite offset is `(-18, -53)`, so the node
position is at the character's feet.

## Beear (`Beear/`)

| Asset | Detail | Use |
|---|---|---|
| `idle_left`, `idle_right` | 6 frames each, 8 fps | Idle |
| `walk_left`, `walk_right` | 8 frames each, 12 fps | Follow / guide movement |
| `parts/*` | 7 modular parts | Reserved for rigged animation |
| `animation_metadata.json` | frame 280x500, pivot (111, 482) | Pivot, scaled to 0.22 in game |

## Chapter 1 – Dark World (`CHAPTERS/CHAPTER 1/`)

* `Map/01_layers/`: `background_clean`, `map_clean_no_labels` (1344x766), 
  `pathway_network_transparent`, `spirits_layer_transparent`, `walkable_collision_mask`.
* Map is an angled bridge painting, not a tile grid. Collision is built by sampling the
  walkable mask into 1418 horizontal runs (verified at runtime).
* `Map/06_navigation_data/map_waypoints.json`: start (72, 532), end (1228, 182),
  10 junctions. Several normalized `v` values are above 1.0, so the pixel values are
  the usable data (see `SPEC_GAPS.md`).
* `Map/02_sprites_shrines/`: start shrine, end shrine, beacon FX.
* `Map/05_tileset_grid/`: 28 tiles at 192x192, 7 columns x 4 rows (unused by the painting map).
* Enemies: Earth Worm (6 emerge + 6 attack frames, 213x511 / 323x531, pivots supplied),
  Flessy Slime (wings, dying and 4 regeneration stages, thrown attack reference),
  Immortal Snail (single full-body sprite), Mini Boss 1 (full sprite, 5-eye tentacle
  creature, attack reference JPEGs, modular sheet, laser beam reference).
* UI: `Conversation cloud.png` (2704x1536 white cloud), `PAUSE MENU.png`,
  `DIE MENU.png`, `COMPLETE MENU.png`, 7 dialogue reference images.

## Chapter 2 – Lava World (`CHAPTERS/CHAPTER 2/`)

* `Map/manifest.json` lists 33 sprites with exact source coordinates:
  10 platforms, 6 cliff tiers, 6 ladders, 4 bridge/chain pieces, 4 structures/props,
  3 hazards, 3 backgrounds/tiles.
* Enemies: Earth Worm, Flessy Slime, Mini Boss 2 (full sprite, spikes attack, laser,
  modular sheet, attack reference).
* `Background/Chapter 2/`: parallax backgrounds, pixel art pack, props, tiles.

## Chapter 3 – Heaven World (`CHAPTERS/CHAPTER 3/`)

* Map: 72 x 42 tiles at 32 px (2304x1344). Physics: gravity 1400, run 220,
  jump -520, bounce pad -780, ladder 160, hitbox 18x28.
* Tileset: 28 tiles (8x4) at 32 px, including 16 autotile solids, 3 ladders,
  cracked block, secret wall, one-way cloud, ice spikes, bounce pad, 3 gates, caged ladder.
* Entities: 3 keys, start/checkpoint flags, locked and open exit door.
* Map data contains layer arrays, gate bindings, one secret wall, and keys.
* Enemies: Earth Worm, Flessy Slime, Immortal Snail, Leach Ghost, Mini Boss 3
  (arachnid, full creature, 7 legs, articulated leg segments).

## Chapter 4 – Icedarkness World (`CHAPTERS/CHAPTER 4/`)

* Map: 144 x 92 tiles at 16 px (2304x1472); `map_grid.csv` and `collision_grid.csv`
  both verified 92 rows x 144 columns.
* `map_schema.json`: 6 zones, 6 keys, 6 gates, 4 bosses (3 mini + final), 4 warps,
  6 checkpoints, start tile, player physics hints.
* Tileset: 128x64 (8x4) at 16 px, plus a 2x version and 24 individual 32x32 sprites.
* `godot/FrostCitadelMapBuilder.gd`: supplied builder. Its default paths assume
  `res://frost_lich_citadel_assets/...`; the paths need correcting in the chapter 4 day.
* Enemies: Earth Worm, Flessy Slime, Immortal Snail, Leach Ghost, Worms swarm
  (52 frames at 12 fps, 104 frames at 24 fps), FINAL BOSS (6 animation frames,
  modular parts, attack reference images, 3x2 and 6x1 sheets).

## Backgrounds

* Chapter 1: 1376x768 fog background plus 3 parallax layers and wisps.
* Chapter 2: parallax backgrounds, pixel art pack, sprites and props, tiles and textures.
* Chapter 3: 2304x1344 sky backdrop, 1152x672 parallax clouds, palette JSON/GPL/CSS.
* Chapter 4: backgrounds, environment, platforms, props, structures, tiles.

## Shop (`Shop/`)

* Section 1: 5 upgrade icons, 5 row cards, text and price overlays, buy/back buttons,
  blank templates, `shop_section_1_data.json` (prices 10/10/30/500/50, palette,
  bounding boxes for a 1024x562 screen).
* Section 2: 6 quest icons, 6 quest rows, claim/back buttons, mana coin icons,
  header, panels, tabs, `full_screen_reference.png`, manifest.

## Dashboard (`DASHBOARD/`)

* `Dashboard.png` (2048x2048) is a menu mock-up with baked text: MAINFRAME,
  START NEW GAME, SHOP, COMPLETED CHAPTERS, HELP, SETTINGS, EXIT.
  The baked text is not usable as UI art, so the dashboard uses the supplied
  Chapter 1 fog background and keeps the same menu structure and dark palette.
* `Dashboard when game is continue.png` shows the Continue state.

## Working copies (`assets/`)

336 files, 57 MB: `player/`, `beear/`, `chapters/ch1..ch4/`, `ui/` (dashboard,
pause, death, complete, conversation, shop sections), `backgrounds/`, `enemies/`
(Chapter 1 enemy art plus final boss frames).
