# Specification Gaps and Chosen Defaults

The Master prompt and chapter prompts do not define every number. This list records
what is missing and what the project uses until you confirm a different value.
These defaults are centralised in `scripts/autoload/game_state.gd` and the entity scripts.

## Numbers not supplied

| Item | Supplied value | Default used | Where |
|---|---|---|---|
| Base bullet damage | none | 10 | `GameState.PLAYER_BASE_BULLET_DAMAGE` |
| Normal enemy attack damage | range 8-10 | 9 | `Enemy.attack_damage` |
| Normal enemy attack cooldown | none | 1.4 s | `Enemy.ATTACK_COOLDOWN` |
| Player safe-regeneration rate | "regenerate when safe" | 3 HP/s after 1.5 s safe | `Player._update_health` |
| Player move speed | none | 210 px/s | `Player.WALK_SPEED` |
| Player jump velocity | Chapter 3 gives -520 for a 32 px stickman | -430 | `Player.JUMP_VELOCITY` |
| Player crouch speed | none | 110 px/s | `Player.CROUCH_SPEED` |
| Beear follow distance | "reasonable distance" | 64 px | `Beear.FOLLOW_DISTANCE` |
| Beear follow speed | none | 130 px/s | `Beear.MOVE_SPEED` |
| Beear regeneration rate | 3 HP/s, when safe | 3 HP/s | `Beear.REGEN_PER_SECOND` |
| Beear enemy-alert radius | "nearby" | 170 px | `Beear.ENEMY_ALERT_RADIUS` |
| Boss contact damage | mini-boss 12-15, final 15 | 12 | `Boss.contact_damage` |
| Boss attack cooldown | none | 2 s | `Boss.attack_cooldown` |
| Player name rules | "any suitable name" | 1-16 characters | dashboard name field |
| Death behaviour | death screen exists, no rule | retry chapter, keep coins | `DeathScreen` |

## Missing metadata or assets

1. **Mini Boss 1 and 2 attack specs.** The prompts point to a "Mini Boss 1 folder" for
   attacks. The folder only has a sprite, a modular sheet, and reference JPEGs
   (`Attck thrown by this creature.jpg`, `Laser beam.jpg`). There are no frame sizes,
   pivots, damage or cooldowns. Chapter 3 Mini Boss 3 has a full manifest.
2. **Final boss animation metadata.** 6 frames and two sheets exist, but no frame size,
   fps or attack timing.
3. **Three Chapter 4 mini-boss sprites.** The map schema names them (Citadel Warden,
   Bone Sovereign, Abyssal Lord) but supplies no art. Plan: reuse Mini Boss 1-3 art
   unless new art arrives.
4. **Enemy idle/damage/death animations.** Slimes have wings and regeneration stages,
   worms have emerge and attack, snails have one sprite. There is no separate hurt or
   death animation for most enemies.
5. **Audio.** No music or sound effects in the package.
6. **Reload indicator, health bars, mission panel.** No art supplied for these HUD
   parts. They are built from Colours taken from the shop palette.
7. **Coin placement.** Limits are given (60/70/80/90) but no coordinates. The game
   must generate valid placements from map collision data.
8. **No player start and end for Chapter 2.** Only the composite level manifest exists.
9. **Chapter 2 hazards** have no damage values.
10. **No chapter 2-4 scenes yet.** `ChapterData` lists
   `res://scenes/chapters/chapter_2.tscn` to `chapter_4.tscn`. These files do not
   exist on Day 1. `dashboard.gd` checks `ResourceLoader.exists()` before it changes
   scene and shows "Chapter N is not built yet" instead. The day1 asset-path check
   reports them as forward references, not load errors.

## Map ambiguities

1. **Chapter 1 map view.** The map is an angled painting of bridges with a walkable
   mask, but the player is a side-view platformer character with jump and crouch.
   Current build: the painting is used as a backdrop with collision from the mask.
   The final camera and movement style must be decided before enemy spawning.
2. **Waypoint data bug.** `map_waypoints.json` has normalized `v` values above 1.0
   (for example J05: 0.8681, J06: 1.0248). Only the pixel coordinates are used.
3. **Chapter 1 tileset unused.** The 192x192 tiles do not match the painted map.
4. **Chapter 4 builder paths.** `FrostCitadelMapBuilder.gd` points at
   `res://frost_lich_citadel_assets/`; the real folder is
   `res://assets/chapters/ch4/`. Also `_spawn_entity` uses tile id 18 for gates while
   the schema uses tile id 7. Both need correction on the Chapter 4 day.
5. **Chapter 4 collision CSV meaning.** It has values 0-6 and the schema defines them,
   but the grid is not referenced by the builder, which uses `map_grid.csv` only.
6. **Gate key pairing.** Key B sits next to Gate B in the schema, so the gate may be
   open when reached. Needs playtesting in the Chapter 4 day.

## Rules with no numeric answer

* How much damage ends the run when the player has Life Line lives.
* Whether shop purchases persist through New Game (current: no, a new game resets them).
* What happens to Beear's health when a chapter is replayed.
* Whether the player keeps coins when retrying a chapter.

## 11. Chapter 1 traversal (resolved)

The supplied walkable mask is an angled top-down network of narrow paths. The
chapter now uses top-down movement:

* Map scale 1.0, camera limits 1344 x 766.
* The white area of the mask is walkable; the dark area becomes wall collision.
* A widened copy of the mask (`walkable_mask_wide.png`, made by
  `tools/smooth_mask.gd`, radius 4) closes small black cracks in the paths.
  The original mask stays unchanged.
* The player footprint is a single point with the same walk test, so narrow
  paths do not trap the body. W, S and the arrow keys move in four directions.
* The player spawns at the supplied start point (72, 532). The shrine art is
  drawn with its base centre on that point, so the start and the shrine line up.
* `tests/walk_demo.tscn` walks the player from the start shrine to the exit
  (1228, 182) and reports the arrival. It is a test tool, not part of the game.

Open items: Beear spawn, enemies, coins and mini-boss still belong to the next
day.
