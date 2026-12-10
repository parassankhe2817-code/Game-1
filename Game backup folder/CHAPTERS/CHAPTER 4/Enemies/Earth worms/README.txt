Segmented Worm 2D Game Asset Pack
=================================
All sprites are 32-bit RGBA transparent PNGs isolated cleanly from the ground (no dirt, rocks, or dust attached).

Folder Structure:
1. 01_full_worm/
   - worm_full_isolated.png : Complete isolated worm sprite with rounded bottom base cap.

2. 02_animations_emerge_and_attack/
   - emerge_01.png .. emerge_06.png + worm_emerge_spritesheet.png :
     6-frame ground emergence animation (frame size: 213x511, bottom-center pivot at [106, 503]).
   - attack_01_windup.png .. attack_06_idle_roar.png + worm_attack_spritesheet.png :
     6-frame attack sequence covering coiled wind-up, forward bite lunge, cyan slime spit attack, and recoil
     (frame size: 323x531, bottom-center pivot at [118, 523]).

3. 03_modular_rigging_parts/
   - part_01_head_maw.png through part_08_segment_base_cap.png + vfx_slime_spit_orb.png :
     Individual curved-overlap segments and VFX for bone/IK rigging in Godot, Unity, GameMaker, or Spine.

4. spritesheet_metadata.json
   - Exact frame dimensions, pivot points, and part sizes for automated engine import.
