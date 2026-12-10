# Frost Lich Citadel — 2D Metroidvania Asset & Godot 4 Map Package

## Folder Structure
- `data/map_grid.csv` — `144 x 92` integer tile matrix (`16x16 px` per tile = `2304 x 1472 px` world).
- `data/collision_grid.csv` — `144 x 92` collision mask (`0=empty, 1=solid, 2=one_way, 3=ladder, 4=hazard, 5=breakable_secret, 6=locked_gate`).
- `data/map_schema.json` — Machine-readable schema for your AI agent & Godot builder (`zones`, `entities`, `keys`, `locks`, `bosses`, `warps`, `checkpoints`, `player_physics`).
- `assets/tileset/frost_citadel_tileset_16x16.png` — Native 16x16 pixel-art tileset (`128x64 px`, 8x4 grid).
- `assets/tileset/frost_citadel_tileset_32x32.png` — 2x nearest-neighbor HD tileset (`256x128 px`).
- `assets/sprites/` — 24 individual 32x32 transparent PNG sprites (`tile_00`..`tile_15`, `entity_00`..`entity_07`).
- `assets/reference_crops/` — Cropped Zone 1–6 plates, UI legend, compass rose, and darkened atmospheric parallax backdrop.
- `godot/FrostCitadelMapBuilder.gd` — Godot 4.x `@tool` + runtime `Node2D` level generator script.
- `scripts/reconstruct_map.py` — Standalone Python verification renderer.
- `preview/reconstructed_map_preview.png` — Full rendered `2304 x 1472 px` verification image.

## Quick Start in Godot 4.x
1. Copy `frost_lich_citadel_assets/` into your Godot project root (`res://frost_lich_citadel_assets/`).
2. In **Project Settings -> Rendering -> Textures -> Canvas Textures**, set **Default Texture Filter** to `Nearest` for crisp pixel art.
3. Create a new `2D Scene` (`Node2D`), attach `res://frost_lich_citadel_assets/godot/FrostCitadelMapBuilder.gd`, and toggle **Rebuild In Editor** in the Inspector (or run the scene).
4. The script automatically generates `BackgroundLayer`, `TerrainCollisionLayer` (with physics collision shapes), `InteractivePropsLayer`, and `Entities` (`Area2D` + `Sprite2D` + `CollisionShape2D` for Start, Keys A–F, Gates A–F, 4 Bosses including the Final Frost Lich, 6 Checkpoints, and 4 Warp Portals).
