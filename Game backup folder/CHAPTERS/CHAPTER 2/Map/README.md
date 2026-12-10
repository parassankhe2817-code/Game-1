# Volcanic 2D Platformer Asset Pack

Extracted from the 1024x661 volcanic platformer level artwork. All foreground sprites are saved as **RGBA PNGs with transparent backgrounds**, and `manifest.json` provides exact `(x, y, width, height)` coordinates to reconstruct the full scene in Unity, Godot, Phaser, or GameMaker.

## Folder Structure

- **`01_platforms/`** (10 assets): Floating stone & dirt platforms with transparent backgrounds.
- **`02_terrain_cliffs/`** (6 assets): Multi-tier bottom-left and bottom-right volcanic rock cliffs (both full assemblies and separate upper/lower tiers).
- **`03_ladders/`** (6 assets): Climbable iron/wood rung ladders with transparent rung openings.
- **`04_bridges_and_chains/`** (4 assets): Metal suspension rail bridge, hanging chain segments, and hanging grab-ring chain.
- **`05_structures_and_props/`** (4 assets): Stone castle gatehouse with barred iron gate, left/right wooden signposts, and skull prop.
- **`06_hazards_and_spikes/`** (3 assets): Horizontal iron spike row, diagonal slope spikes, and rock stalagmites.
- **`07_backgrounds_and_tiles/`** (3 assets):
  - `clean_volcanic_background.png`: Foreground-removed 1024x661 volcanic mountain & lava backdrop.
  - `full_level_reference.png`: Original 1024x661 level composition.
  - `tileable_platform_segment.png`: Repeatable middle rock platform tile for custom platform widths.
- **`manifest.json`**: Exact pixel coordinates and dimensions for every extracted sprite.
