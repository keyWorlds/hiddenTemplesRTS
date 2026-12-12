# Project Status — hiddenTemples RTS

> Hand-maintained checklist. `[x]` done, `[ ]` open, `[~]` partial.
> **Last updated against:** `57d2424` (2026-11-29, "Merge branch 'importv4' into dev") on branch `dev`.

Long-term plan: see [ROADMAP.md](ROADMAP.md).

## Overview

2D RTS inspired by *Populous: The Beginning*, built in Godot following SteinCodes tutorials, with Kenney medieval RTS assets.
Godot project lives in `project/` (main scene `src/scenes/ui/Menu.tscn`); code in `project/src/scripts`, scenes in `project/src/scenes`.

## Recent history

| Date | Commit | Summary |
|---|---|---|
| 2026-11-29 | `57d2424` | Merge `importv4` into `dev` (all work now on `dev`) |
| 2026-11-29 | `ccb3bca` | Update files in v4 (reimport, `.godot/` cache, `.ctex`) |
| 2026-11-28 | `c618e32` | Migrate to Godot v4 (converter run) |
| 2021-08-06 | `ddd3244` | Add walkable areas WIP |
| 2021-07-30 | `1e23a95` | Reorganize scenes, start docs |

## Godot 3 → 4 migration (state on `dev`)

- [x] Project converted: `config_version=5`, `config/features=("4.7")`
- [x] Autoload `LoadedGames` and input actions kept
- [x] Assets reimported by Godot 4 (`.ctex`, `project/.godot/`)
- [x] Scripts ported: `@onready`, `CharacterBody2D` in `unit.gd`, `PackedVector2Array`
- [x] Renderer: removed Godot 3 `GLES2` driver; set `renderer/rendering_method="gl_compatibility"` (not run in editor)
- [x] `.gitignore` replaced with a Godot-project one (ignores `.godot/`, `.import/`)
- [x] Untracked generated files (`project/.godot/`, `project/.import/`, root `.import/`); Godot regenerates them on open
- [ ] `Main.tscn` is still `format=2` (Godot 3 style); re-save all scenes in the Godot 4 editor
- [x] `Navigation2D` nodes replaced by plain `Node2D` parents in `WalkableArea.tscn` / `building_base.tscn`; units get the `NavigationRegion2D` as `nav2d`
- [x] `WalkableArea.tscn` TileMaps/TileSets migrated to Godot 4 atlas sources; all 56 environment cells preserved and the 15-source path TileSet restored
- [x] Navigation polygon rebuilt from its saved outlines; startup map synchronization now enables path queries
- [x] Godot 4.7.2 headless smoke test confirms both areas retain 56 cells and a unit moves along a generated path (`project/tests/tilemap_migration_smoke.gd`)
- [x] `unit.gd`: `path.remove_at(0)`; `start_move_selection` uses `NavigationServer2D.map_get_path` (still manual path following; `NavigationAgent2D` later)
- [x] Drag-box selection now uses mouse events and world-space unit positions; reverse-direction drag and Shift-add pass a headless smoke test. The separate `SelectionBox.tscn` script remains unused.
- [x] `load.gd`: `DirAccess.open()` (Godot 4 has no `DirAccess.new()` + `open`), fixed Load → Main path (`src/scenes/Main.tscn`)
- [x] Godot 4 camera zoom uses a smoothed, clamped target; wheel zoom continues through mouse motion and min/max limits pass a headless smoke test (`project/tests/camera_zoom_smoke.gd`)
- [x] Removed `kenvector_future_thinn.ttf` (crashed Godot 4 import): Buttons/ButtonsCU/unit labels now use the default theme font (size 17 where set). `kenvector_future.ttf` is unused; if it also crashes the import, delete it
- [x] Runtime-crash audit (static, not run): null `unit.nav2d` on right-click move, drag-select rewritten (no more empty `Area2D` query / endless `deselect_all_units` loop), camera zoom direction and pan speed for Godot 4 `zoom`, signal params, `ExitDialog.popup_centered()`, Label/TextureButton props (`horizontal_alignment`, `ignore_texture_size`), guarded `connect()` to missing parent methods
- [x] Move command no longer depends on `unit.nav2d` (was a `Node2D`, crashing with `get_simple_path`): `start_move_selection` queries `NavigationServer2D.map_get_path` on the unit's world 2D navigation map, which all `NavigationRegion2D` nodes join. The navigation path and unit movement are smoke-tested.
- [ ] Re-check collision layers, `Area2D` signals, camera pan, and dialogs (zoom is headless-tested)
- [ ] Manual regression run in Godot 4 (GUI/input interactions remain unverified)
- [ ] Export presets and templates

## Implemented (pre-migration features; need re-verification in Godot 4)

- [x] Main menu: Start, Load, Exit
- [x] Scene navigation Menu / Load / Main
- [x] Camera pan/zoom (`camera2d.gd`; zoom target and limits headless-tested)
- [x] Unit click selection, name label, life bar
- [x] Unit movement and right-click move command
- [x] Town center: select, shelter units, spawn "brave" units
- [x] Resource sources with work slots
- [x] Exit-to-menu confirmation dialog
- [x] Walkable areas (WIP, `WalkableArea.tscn`)

## Partial / open gameplay

- [x] Drag-box multi-selection with Shift-add
- [~] Resource gathering (nothing delivered, counter never updated)
- [~] Pop sheltered units (only prints; shelter frees units)
- [~] Load game menu (lists saves, state never loaded)
- [ ] Save game, load game state
- [ ] Resource economy and UI counter
- [ ] Building placement, unit types, combat, enemy AI, win/lose
- [ ] Audio, settings menu, minimap/fog, multiple maps
- [ ] Remove debug `print()` calls; reduce hard-coded node paths
- [ ] Tests / CI

## Next steps

1. [x] Migrate project to Godot 4 and merge into `dev`
2. [x] Clean repo: Godot `.gitignore`, untrack `.godot/` and `.import/`, fix GLES2 setting
3. [~] Migrate remaining scenes and complete a manual regression pass; `WalkableArea` TileMaps/navigation and headless movement are verified
4. [x] Fix and smoke-test drag-box selection; continue manual regression testing of existing features
5. [ ] Gather loop + resource counter; non-destructive shelter; save/load
6. [ ] Export presets and smoke-tested Windows build
