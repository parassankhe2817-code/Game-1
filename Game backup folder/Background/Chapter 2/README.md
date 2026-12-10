# Volcanic World 2D Game Asset Pack

Extracted and processed from the source volcanic eruption landscape (`758x512`).

## Folder Structure

### 1. `parallax_backgrounds/` (`758x512` PNGs with Alpha)
Stack in order from back to front in your 2D camera/parallax system:
- `layer_0_storm_sky.png` — Dark thundercloud & lightning sky backdrop (suggested scroll speed: `0.1x`)
- `layer_1_distant_volcanoes_and_plumes.png` — Erupting volcanoes & towering ash plumes with transparent sky (`0.25x`)
- `layer_2_midground_lava_valley.png` — Winding molten lava rivers & lava waterfall cliff (`0.55x`)
- `layer_3_foreground_basalt_ledge.png` — Foreground dark basalt rock ridge & lava cracks (`1.0x`)

### 2. `sprites_and_props/` (Transparent PNG Cutouts)
- `prop_volcano_eruption_left.png` — Main left erupting volcano & ash column
- `prop_volcano_eruption_center.png` — Central erupting volcano & ash plume
- `prop_volcano_cone_right.png` — Distant steaming volcano peak
- `prop_lava_waterfall_cliff.png` — Rocky cliff with cascading lava waterfall
- `prop_magma_crater_vent.png` — Steaming volcanic crater / hazard spawner
- `fx_lava_ember_splash.png` — Fiery lava splash / particle burst
- `prop_basalt_boulder_left.png` — Foreground rock cluster (left)
- `prop_basalt_boulder_center.png` — Foreground rock cluster (center)

### 3. `tiles_and_textures/` (Seamless PNG Tiles & Platforms)
- `tile_basalt_rock_128x128.png` — Seamless 128x128 dark volcanic rock tile
- `tile_molten_lava_128x128.png` — Seamless 128x128 molten lava hazard tile
- `tile_cracked_magma_ground_128x128.png` — Seamless 128x128 magma-veined ground tile
- `platform_volcanic_ledge_256x64.png` — Horizontally seamless 256x64 floating/ground platform strip

### 4. `pixel_art_pack/` (32-Color Retro Pixel-Art Conversions)
- `pixel_scene_380x256.png` — Full pixel-art reference scene
- `pixel_layer_0_sky.png` through `pixel_layer_3_foreground.png` — 4 pixel-art parallax layers
- `pixel_tile_basalt_64x64.png`, `pixel_tile_lava_64x64.png`, `pixel_platform_128x32.png` — Pixel-art tiles & platform
- `pixel_prop_volcano_left.png`, `pixel_prop_lava_waterfall.png`, `pixel_prop_magma_vent.png` — Pixel-art props
