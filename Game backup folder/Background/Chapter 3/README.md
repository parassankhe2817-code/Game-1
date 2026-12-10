# Asset Pack — Cloud Canyon & Flying Birds (`image_52f82e.jpg`)

## Contents

1. **`01_sprites_transparent/`**
   - `bird_01.png` – `bird_15.png`: Individual alpha-matted, color-decontaminated transparent PNG cutouts of all 15 birds in the scene.
   - `birds_spritesheet.png`: 5×3 transparent PNG sprite sheet containing all 15 birds on a uniform grid.
   - `sprites_atlas.json`: Bounding-box coordinates (`x`, `y`, `width`, `height`) for each bird in both the sprite sheet and the original `1024×682` image.

2. **`02_sprites_raw_crops/`**
   - `bird_01_crop.png` – `bird_15_crop.png`: Lossless PNG rectangular crops with a 14px context margin around each bird.

3. **`03_layers_and_backgrounds/`**
   - `background_no_birds.png`: Clean, bird-free background plate (`1024×682`) for compositing animated sprites.
   - `layer_sky_sunbeams.png`: Upper sky & golden sunbeams layer (`1024×330`).
   - `layer_cloud_canyons.png`: Lower cloud canyon & mesa layer (`1024×402`).

4. **`04_color_palette/`**
   - `color_palette_swatch.png`: Visual swatch reference card of the 8 dominant & accent colors.
   - `palette.json`: Structured color palette data (HEX, RGB, HSL, coverage %).
   - `palette.css`: CSS custom properties (`:root` variables).
   - `palette.gpl`: GIMP / Inkscape / Aseprite palette file.

5. **`05_responsive_and_crops/`**
   - `original_1024x682.png` & `original_1024x682.webp`
   - `medium_768w.webp` (`768×512`), `small_480w.webp` (`480×320`), `thumbnail_256x170.png` (`256×170`)
   - `crop_16x9_widescreen.png` (`1024×576`), `crop_1x1_square.png` (`682×682`), `crop_9x16_vertical.png` (`384×682`)
