# Beear – Four Worlds

A four-chapter 2D pixel-art action game in Godot 4.3. This repository is a work in
progress; Day 1 built the asset analysis, the project foundation and the Chapter 1
map scene.

## Current state (Day 1)

* Project opens and runs. Boot scene loads the dashboard.
* Dashboard: New Game with name entry, Continue (when a save exists), Completed
  Chapters, Help, Settings with saved brightness, Exit.
* Chapter 1 scene: real map art, top-down movement along the supplied walkable
  path mask, player with mouse aim, shooting, 30-round magazine, automatic 1 second
  reload, health regeneration, Beear companion, HUD, Communication Cloud opening
  dialogue, pause with save, death screen.
* Central state and save system, shop price logic, enemy and boss base classes.
* Missions, enemies, coins, mini-boss, shop UI and chapters 2-4 are next.

## Open the project

1. Install Godot 4.3 or newer (standard build, not .NET).
2. Import `project.godot`.
3. Press F5.

The original asset package stays in `Game backup folder/` and is not imported.

## Controls

| Key | Action |
|---|---|
| A / D or arrows | Move left and right; in Chapter 1 also W / S or up and down |
| Space | Jump (side-view movement only) |
| C | Crouch |
| Mouse | Aim |
| Left mouse | Shoot |
| Right mouse | Rapid fire (after purchase) |
| R | Beear Protection (after purchase) |
| Escape | Pause and save |

Cheat codes are not implemented yet.

## Test

```
godot --headless --path . res://tests/day1_check.tscn
```
Exit code 0 means every foundation check passed.

The walk test loads Chapter 1 and walks the player from the start shrine to the
chapter exit along the walkable paths:

```
godot --headless --path . res://tests/walk_demo.tscn
```

## Documentation

* [Asset inventory](docs/ASSET_INVENTORY.md)
* [Specification gaps](docs/SPEC_GAPS.md)
* [Architecture](docs/ARCHITECTURE.md)
