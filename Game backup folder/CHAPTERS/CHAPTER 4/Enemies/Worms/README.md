# Dark Worm Swarm — 2D Game Asset Pack

Extracted from your 4.33s animation clip with letterbox bars cropped (`1280x592`), bottom-right watermark cleanly removed, and consistent frame alignment across every frame so animations play without positional jitter.

## Folder Contents

- `sprites_transparent_12fps/` (52 PNG frames, `1280x592` RGBA): Transparent-background worm swarm animation at 12 FPS (recommended for lightweight 2D games).
- `sprites_transparent_24fps/` (104 PNG frames, `1280x592` RGBA): Full-framerate transparent-background animation at native 24 FPS.
- `spritesheets/`:
  - `worm_swarm_sheet_12fps_512w.png`: GPU-safe `4096x1659` sprite sheet (8 columns x 7 rows, `512x237` per frame, 52 frames).
  - `worm_swarm_sheet_24fps_320w.png`: GPU-safe `3840x1332` sprite sheet (12 columns x 9 rows, `320x148` per frame, 104 frames).
  - `spritesheet_metadata.json`: Frame coordinates, grid dimensions, FPS, and normalized pivot `(0.5, 0.5)` for Pygame, Godot, Unity, or Phaser.
- `scene_frames_dark_bg_12fps/` (52 PNG frames, `1280x592` RGB): Cleanly cropped original dark-teal atmospheric frames without watermark (ideal for boss intros, cutscenes, or full-screen backgrounds).

## Playback Tip
For a seamless infinite loop in-game, play frames forward (`0 -> N-1`) and then backward (`N-2 -> 1`) (ping-pong loop).
