ARACHNID CREATURE 2D GAME ASSET PACK
====================================
Extracted from source artwork (image_6d981c.jpg) with flat-field alpha matting
and color decontamination so all fine bristles have clean, halo-free transparency.

DIRECTORY STRUCTURE
-------------------
01_full_creature/
  - arachnid_creature_full.png         : Full 796x507 transparent cutout
  - arachnid_creature_trimmed.png      : Tightly cropped full creature (facing left)
  - arachnid_creature_facing_right.png : Horizontally mirrored variant (facing right)

02_modular_body_and_legs/
  - cephalothorax_head.png             : Isolated hairy head/body with glossy eye cluster
  - leg_01_front_upper.png             : Topmost front jointed leg
  - leg_02_front_mid.png               : Second jointed leg
  - leg_03_mid_upper.png               : Third jointed leg
  - leg_04_mid_lower.png               : Fourth jointed leg
  - leg_05_rear_upper.png              : Fifth jointed leg
  - leg_06_rear_lower.png              : Sixth jointed leg
  - leg_07_bottom_right_tip.png        : Bottom-right partial leg segment

03_articulated_leg_segments/
  - leg_01..06_upper_femur.png         : Upper femur/tibia shaft (body to knee)
  - leg_01..06_lower_claw.png          : Lower tarsus/claw segment (knee to tip)

04_spritesheets/
  - modular_rig_spritesheet.png        : Combined transparent sheet of head + all 7 legs

assets_manifest.json
  - Exact source bounding boxes, sprite sizes, and local pivot coordinates
    (root_pivot_local, knee_pivot_local, tip_local) for Godot, Unity, or Pygame rigging.
