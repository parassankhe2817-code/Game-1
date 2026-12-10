# Abyssal Bridges — 2D Game Map Asset Pack

A modular 2D game map asset pack extracted and prepared from the multi-path stone bridge map (`1344 x 766` px). Designed with **no obstacles, keys, locks, or checkpoints**—featuring a clean **Starting Point** and **Ending Point** connected by an intricate network of winding stone bridges, stairways, and archways.

## Folder Structure

- **`01_layers/`** (`1344 x 766` PNGs)
  - `background_clean.png` — Atmospheric dark gothic mountain & mist backdrop.
  - `pathway_network_transparent.png` — Full stone bridge, archway, staircase, and shrine network isolated on a transparent alpha channel (`RGBA`).
  - `spirits_layer_transparent.png` — Floating spectral wraiths isolated on a transparent alpha channel (`RGBA`) for independent parallax or bobbing animation.
  - `map_clean_no_labels.png` — Full composite map with text labels removed so your engine can render custom UI markers or localized text.
  - `map_labeled_reference.png` — Reference composite map displaying `STARTING POINT` and `ENDING POINT`.
  - `walkable_collision_mask.png` — Grayscale collision/navigation mask highlighting walkable bridge surfaces.

- **`02_sprites_shrines/`** (`RGBA` transparent sprites)
  - `starting_point_shrine.png` — Golden beacon shrine & cliff platform (`137 x 120` px).
  - `ending_point_shrine.png` — Golden summit shrine & spire (`125 x 120` px).
  - `shrine_beacon_fx.png` — Isolated golden light pillar sprite (`40 x 66` px) for additive glow/pulse animations.

- **`03_sprites_spirits/`** (`RGBA` transparent sprites)
  - `spirit_purple_wraith.png` (`245 x 210` px)
  - `spirit_crimson_serpent.png` (`240 x 160` px)
  - `spirit_shadow_wisp.png` (`145 x 160` px)
  - `spirit_ethereal_twins.png` (`229 x 250` px)

- **`04_sprites_architecture/`** (`RGBA` transparent modular props)
  - `archway_warm_portal.png` (`70 x 90` px)
  - `archway_island_shrine.png` (`103 x 94` px)
  - `bridge_crossroad_plaza.png` (`165 x 115` px)
  - `bridge_multi_arch_span.png` (`215 x 115` px)
  - `ruined_broken_bridge.png` (`217 x 104` px)
  - `floating_citadel_island.png` (`180 x 158` px)

- **`05_tileset_grid/`**
  - `tileset_atlas.png` (`1344 x 768` px, 7 columns x 4 rows)
  - `tileset_metadata.json` — Tile grid mapping.
  - `tiles/tile_r0_c0.png` ... `tile_r3_c6.png` — 28 individual `192 x 192` px map tiles.

- **`06_navigation_data/`**
  - `map_waypoints.json` — Pixel `(x, y)` and normalized `(u, v)` coordinates for the **Starting Point** `(72, 532)`, **Ending Point** `(1228, 182)`, and major bridge junctions.

## Recommended Layer Order (Back to Front)

1. `01_layers/background_clean.png` (Parallax factor `0.2x`)
2. `01_layers/spirits_layer_transparent.png` or individual `03_sprites_spirits/*.png` (Parallax factor `0.5x` + gentle sine-wave float)
3. `01_layers/pathway_network_transparent.png` (Parallax factor `1.0x`, gameplay collision layer)
4. Player / Party Token & UI Markers at `STARTING POINT` `(72, 532)` and `ENDING POINT` `(1228, 182)`
