# Architecture

Engine: Godot 4.3, GDScript, Compatibility renderer, 640x360 viewport with
`canvas_items`-style pixel snapping through `window/stretch/mode="viewport"` and
nearest texture filtering.

## Folder layout

```
project.godot
assets/                  working copies of the supplied art
  player/ beear/ ui/ backgrounds/ enemies/
  chapters/ch1..ch4/     maps, tilesets, map data
scripts/
  autoload/              GameState, SaveManager, InputSetup, BrightnessOverlay
  core/                  AssetLibrary, SpriteFactory, ChapterData
  player/ beear/ combat/ enemies/ bosses/ world/ chapters/ ui/ main/
scenes/                  boot, dashboard, player, beear, bullet, coin, chapters, ui
tests/day1_check.tscn    the foundation check
docs/
Game backup folder/      original supplied package, ignored by Godot
```

## Autoloads

1. **GameState** – the only owner of player name, chapter, mission, health, Beear
   health, Mana Coins, lives, deaths, upgrades, prices, collected coin ids, boss
   state. Emits signals; the HUD and chapters listen.
2. **SaveManager** – JSON at `user://beear_save.json` (IndexedDB in HTML5) and
   `user://beear_settings.json`. `has_progress` drives the Continue button.
3. **InputSetup** – registers every control from the Master prompt at runtime.
4. **BrightnessOverlay** – full-screen tint for the brightness setting, layer 100.

## Entities

* `Player` (CharacterBody2D) builds its sprite, gun, muzzle and collider in code.
  Movement, crouch hitbox, 360-degree aim, shooting, 30-round magazine, automatic
  1 s reload, rapid fire, health regeneration. Signals: `ammo_changed`, `fired`.
* `Beear` (Node2D) builds its sprite from the supplied frames. Follows, reacts to
  nearby normal enemies from Chapter 2, regenerates 3 HP/s, protection ability with
  R (5 s protection, 10 s cooldown), hides during boss fights. Chapter 1 sets
  `vulnerable = false`.
* `Enemy` (CharacterBody2D) has one territory radius, passive outside it, chases and
  attacks inside it, has health, damage, coin drop count.
* `Boss` (CharacterBody2D) has its own health bar signal, contact attack, hides Beear,
  reports the boss fight to GameState, grants no duplicate defeat.
* `Bullet`, `ManaCoin` are small reusable scenes.

## Chapter scenes

Each chapter is a scene with its own script that uses shared systems. Chapter 1 shows
the real map at scale 1.0 and uses top-down movement: the supplied walkable mask marks
the paths, the player footprint is a point on a widened copy of the mask
(`walkable_mask_wide.png`), and the dark area becomes wall collision. The player
spawns at the start shrine, Beear follows, and the scene adds HUD, Communication
Cloud, pause and death screens. `tests/walk_demo.tscn` walks the player along the
full path to the exit.

## Save data

`GameState.to_dict()` covers: name, chapter, mission, player and Beear health,
max health, bullet damage, Mana Coins, lives, deaths, bosses defeated, completed
chapters, upgrades with levels, collected coin ids per chapter, session flag and
play time. Settings are saved separately.

## Testing

`godot --headless --path . res://tests/day1_check.tscn` loads Chapter 1 and checks
21 behaviours (assets, animations, collision, HUD, dialogue, ammo, bullet, coin,
duplicate coin, shop price doubling, save/load, damage clamp). It exits with code 1
on any failure.
