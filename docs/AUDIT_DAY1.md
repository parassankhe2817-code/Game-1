# Day 1 Completion Audit — Evidence

Audit date: 2026-12-10. All output below is copied from commands run in this workspace.

## 1. Asset extraction

| Check | Result |
|---|---|
| Source package | `Game backup folder/` — 993 files, 407 MB |
| Working copies | `assets/` — 336 art files + 320 Godot `.import` files, 57 MB |
| Six main directories | `Background`, `Beear`, `CHAPTERS`, `DASHBOARD`, `Player`, `Shop` |

`assets/` tree:

```
assets/backgrounds        4 files (fog background + 3 parallax layers)
assets/beear              28 files (idle/walk left+right frames)
assets/chapters/ch1        17 files (map layers, shrines, collision mask)
assets/chapters/ch2        50 files (platforms, cliffs, ladders, bridges, ...)
assets/chapters/ch3        1 file + map data (badge, JSON, TMX, ASCII, sprites)
assets/chapters/ch4        tileset, map data, boss frames
assets/enemies            8 files at root + 4 subfolders
assets/player             frames for idle/walk/run/jump/crouch + gun
assets/ui                 dashboard, pause, death, complete, cloud, shop
```

`Game backup folder` has a `.gdignore`, so Godot never imports the originals.

## 2. Asset inspection

Images opened and seen (not just file names):

| Asset | Path | What was seen |
|---|---|---|
| Player | `Player/native_1x/idle/idle_01.png` | Black stickman, one arm, side view |
| Beear | `Beear/BEEAR ASSETS/idle_left/idle_left_01.png` | Black hooded bear, glowing blue eyes, stitched body, claws |
| Background Ch1 | `Background/Chapter 1/dark_fog_bg_full.png` | Grey-purple fog mountains with drifting wisps |
| Chapter 1 map | `CHAPTERS/CHAPTER 1/Map/01_layers/map_clean_no_labels.png` | Angled stone bridge network, two golden shrines |
| Chapter 2 | `Background/Chapter 2/asset_sheet_preview.png` | Volcanic layers, lava valley, basalt tiles |
| Chapter 3 | `Background/Chapter 3/03_layers_and_backgrounds/layer_sky_sunbeams.png` | Bright sunlit sky, clouds, birds |
| Chapter 4 | `Background/Chapter 4/backgrounds/frozen_wasteland_full_bg.png` | Ice canyon with frozen storm |
| Chapter 4 boss | `CHAPTERS/CHAPTER 4/Enemies/FINAL BOSS/original_extracted_idle.png` | Black shadow-flower with spiked crown and claw arms |
| Mini Boss 1 | `CHAPTERS/CHAPTER 1/Enemies/Mini boss 1/Full Isolated Creature Sprite.png` | Black tentacle creature with five glowing blue eyes |
| Shop 1 | `Shop/Shop Section 1 assets/02_ui_panels_and_buttons/main_shop_panel_complete.png` | Five rows with prices 10/10/30/500/50 and BUY buttons |
| Shop 2 | `Shop/Shop Section 2 assets/full_screen_reference.png` | Six quest rows with CLAIM buttons |
| Dashboard | `DASHBOARD/Dashboard.png` | Dark gothic menu with baked text MAINFRAME, START NEW GAME |

Metadata and data files read:

* `Player/animations_metadata.json` — frame 54x58, baseline y 53, anchor x 18,
  idle 2@4, walk 6@10, run 6@14, jump 5@12, crouch 4@8, muzzle points.
* `Beear/BEEAR ASSETS/animation_metadata.json` — frame 280x500, pivot (111, 482),
  4 animations, 7 modular parts.
* `CHAPTERS/CHAPTER 1/Map/06_navigation_data/map_waypoints.json`
* `CHAPTERS/CHAPTER 1/Map/05_tileset_grid/tileset_metadata.json` — 28 tiles, 192x192,
  7 x 4.
* `CHAPTERS/CHAPTER 1/Map/assets_manifest.json`, `Map/README.md`
* `CHAPTERS/CHAPTER 2/Map/manifest.json` — 33 assets with source rectangles.
* `CHAPTERS/CHAPTER 3/Map/map_data/map_impossible_labyrinth.json` and `.tmx`
* `CHAPTERS/CHAPTER 4/Map/data/map_schema.json`, `map_grid.csv`, `collision_grid.csv`
* `CHAPTERS/CHAPTER 4/Map/godot/FrostCitadelMapBuilder.gd`
* `Shop/Shop Section 1 assets/07_data_and_manifest/shop_section_1_data.json`
* All four `Prompt_for_chapter_*.md`, `Prompt for Chapter 4.md`, `Prompt for Beear.md`,
  `Player prompt.md`, `Prompt for Shop.md`, `Prompt of Dashboard System.md`.

## 3. Map verification

**Chapter 1** — image 1344x766; collision mask 1344x766. Start (72, 532),
end (1228, 182), 10 junctions (J01 218,536 … J10 1125,195). Normalized `v` values
reach 1.5078, so pixel values are used. Runtime collision: 1418 runs.

**Chapter 2** — `manifest.json` source 1024x661, 33 assets:
10 platforms, 6 terrain cliffs, 6 ladders, 6 chain/bridge, 4 props, 3 hazards.
No start or end point is supplied.

**Chapter 3** — JSON and TMX both say 72 x 42 tiles at 32 px (2304x1344).
Physics: gravity 1400, run 220, jump -520, bounce -780, ladder 160, hitbox 18x28.
9 layers of 42 rows. 8 entities (spawn, 3 checkpoints, 3 keys, exit).
3 gates: tile 25 needs key 1, tile 26 needs key 2, tile 27 needs key 3.
1 secret wall. 5-step verified solution order.

**Chapter 4** — 144 x 92 tiles at 16 px. `map_grid.csv`: 144 columns, 92 rows.
`collision_grid.csv`: 144 columns, 92 rows. 6 zones:
Z1 Frozen Wastes, Z2 Ruined Citadel, Z3 The Ice Chasm, Z4 Frost Crypts,
Z5 The Abyssal Keep, Z6 Frost Lich Throne. 6 keys, 6 gates, 35 secrets,
4 warps, 6 checkpoints. Bosses at tiles: Citadel Warden (51, 52),
Bone Sovereign (122, 74), Abyssal Lord (75, 13), Frost Lich (124, 14).

## 4. Godot project

* Path: `/workspace/chats/1f1caa66b22428d1ee22dae9/project.godot`
* Version: `4.3.stable.official.77dcf97d8`
* Renderer: `renderer/rendering_method="gl_compatibility"` (desktop and mobile),
  viewport 640x360, stretch mode `viewport`, nearest texture filter.
* 21 GDScript files, 11 scenes, 2 test files.
* Boot run `--quit-after 180`: exit 0. Editor open `--editor --quit`: exit 0.
* Output: only `libfontconfig.so.1: cannot open shared object file` (system
  library of the headless VM, not a project error).

## 5. Architecture

| System | File | Evidence |
|---|---|---|
| Player | `scripts/player/player.gd` | CharacterBody2D, gun, muzzle, 30-round magazine, 1 s reload, crouch hitbox 16x26, regen |
| Beear | `scripts/beear/beear.gd` | Node2D, follows at 64 px, 130 px/s, protection, hide for boss |
| Enemies | `scripts/enemies/enemy.gd` | territory radius, chase, attack, health, coin drop |
| Bosses | `scripts/bosses/boss.gd` | health signal, contact attack, `defeated`, hides Beear |
| Weapon | `player.gd::_update_weapon/_fire` | 360-degree aim, left mouse, rapid fire, magazine |
| Bullets | `scripts/combat/bullet.gd` + `scenes/combat/bullet.tscn` | Area2D, damage from `GameState.bullet_damage` |
| Collectibles | `scripts/world/mana_coin.gd` | stable coin id, one-time collect |
| Chapters | `scripts/core/chapter_data.gd`, `scripts/chapters/chapter_1.gd` | 4 chapter records; Chapter 1 scene builds map, collision, player, Beear, UI |
| UI | `scripts/ui/*.gd` | dashboard, HUD, cloud, pause, death; 5 scenes |
| Shop | `scripts/autoload/game_state.gd` | catalogue, price doubling, `purchase()`; **no shop screen yet** |
| Save | `scripts/autoload/save_manager.gd` | JSON at `user://beear_save.json`, settings file, `has_progress` |

## 6. Error verification

* Startup errors: none in boot, editor open, or the test run.
* Script errors: none; all 21 scripts parse.
* `res://` scan: 29 references in `scripts/` and `scenes/`, 26 exist, 3 do not:
  `scenes/chapters/chapter_2.tscn`, `chapter_3.tscn`, `chapter_4.tscn`.
  These are forward references in `chapter_data.gd`. `dashboard.gd:203` checks
  `ResourceLoader.exists()` and shows "Chapter N is not built yet" instead of
  loading. No runtime load error.
* Missing assets: Mini Boss 1/2 attack frame data, final boss frame data,
  Chapter 4 mini-boss sprites, audio, HUD art, coin coordinates. Listed in
  `docs/SPEC_GAPS.md`.
* Chapter 4 builder: paths start with `res://frost_lich_citadel_assets/` and gate
  id 18 vs schema 7. The builder is not loaded on Day 1. To fix on Chapter 4 day.

## 7. Verdict

| Requirement | Verdict | Evidence |
|---|---|---|
| Asset extraction | PASS | 336 files in `assets/`, 6 directories |
| Asset inspection | PASS | 12 images seen, 12 metadata files read |
| Chapter 1 map and waypoints | PASS | JSON read; mask 1344x766; 1418 collision runs |
| Chapter 2 environment | PASS | 33-asset manifest; lava pack seen |
| Chapter 3 72x42 map | PASS | JSON + TMX agree; 9 layers |
| Chapter 4 144x92, zones, bosses | PASS | CSV 92x144 x2; 6 zones; 4 boss tiles |
| Project opens | PASS | boot and editor exit 0 |
| Renderer 2D Compatibility | PASS | `gl_compatibility` in `project.godot` |
| Player, Beear, enemy, boss, bullet, coin architecture | PASS | files above |
| Chapter and save architecture | PASS | files above |
| Shop architecture | PARTIAL | data + purchase logic only; no shop screen |
| UI appearance | NOT TESTED | no display in this VM; scenes exist but were never seen on screen |
| Test suite | PASS | `day1_check.tscn`: 21 checks, 0 failures, exit 0 |
| Chapter 1 traversal | PASS (fixed) | Top-down walk from start shrine to exit; see section 9 |

Day 1 mandatory requirements pass. Two items stay open and are reported:
the shop screen (later day) and the visual check of the UI (needs a display).

## 8. Second pass, same day: the game was put on screen

The first audit could not look at the UI. This pass exported the project to the
web (`build/web/`, preset `export_presets.cfg`) and opened it in the cloud
browser. Screenshots are in `shots/`. Found and fixed:

| Problem seen on screen | Fix |
|---|---|
| Dashboard menu buttons were 340 px wide in a 244 px panel, so labels ran over the artwork | Menu buttons are 204 px; content column untouched |
| Name entry text touched the input box | Shorter text, content spacing 10 |
| Dialogue cloud showed the baked transparency checkerboard | New clean copy `assets/ui/dialogue_cloud_clean.png` made by `tools/clean_cloud.gd`; original untouched |
| Dialogue speaker sat on the black cloud spikes | Speaker and text moved inside the white area |
| Player drawn behind the start shrine | Player `z_index = 3` |
| Pause and death screens drew their own labels over baked art labels | Dark panel covers the baked labels; one label set remains |
| Player could fall out of the map forever | Safe reset to the start when the player falls below the map; world edge walls |

Still broken (not fixed):

* Shop screen does not exist yet.
* Chapter 2, 3 and 4 scenes are still guarded forward references.

Checks after the fixes: `day1_check.tscn` 21 checks, 0 failures, exit 0. Web
export exit 0 with no errors. Browser console shows only WebGL performance
warnings.

## 9. Third pass: Chapter 1 top-down movement and dialogue size

Changes:

* Chapter 1 is now top-down at map scale 1.0. The white mask area is walkable and
  the dark area is wall collision. Small cracks in the paths are closed by a
  widened copy of the mask (`assets/chapters/ch1/01_layers/walkable_mask_wide.png`,
  made by `tools/smooth_mask.gd`); the supplied mask file is unchanged.
* The player uses a point footprint on the mask, so it follows the paths instead
  of catching on corners. W, S, A, D and the arrow keys move it.
* The player spawns on the supplied start point (72, 532) and the start shrine is
  drawn with its base centre on that point, so start and shrine line up.
* Walk test: `tests/walk_demo.tscn` walks the player from the start shrine along
  the mask route to the exit. Result: `arrived=(1228, 184)` against the supplied
  exit (1228, 182). Screenshots: `shots/walk1.png` ... `shots/walk4.png`.
* Communication Cloud text: speaker 16 px, line 21 px, placed inside the white
  cloud area.
* Removed build labels that are not in the repository: `FOUNDATION BUILD — DAY 1`
  (dashboard) and `FOUNDATION BUILD — CHAPTER 1 MAP` (HUD). The dashboard message
  for a missing chapter now says `Chapter N is not available in this build.`

Checks: `day1_check.tscn` 21 checks, 0 failures, exit 0. Web export exit 0.
