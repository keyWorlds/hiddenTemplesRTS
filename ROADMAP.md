# Roadmap — hiddenTemples RTS

> Hand-maintained. `[x]` exists in code, `[~]` partial, `[ ]` planned. Current state and migration tasks: see [STATUS.md](STATUS.md).
> Theme: medieval "hidden temples" (Kenney medieval RTS assets), Populous-inspired.

## Phase 0 — Foundation (Godot 4 stabilization)

- [x] Godot 4 conversion merged into `dev`
- [x] Clean `.gitignore`, generated caches untracked
- [~] `WalkableArea` TileMaps/TileSets and navigation migrated; 56 cells per area and unit path-following pass headless smoke tests. Remaining scenes and GUI regression are open.
- [ ] Regression pass of existing features; remove debug prints
- [ ] Export preset + smoke-tested Windows build

## Phase 1 — Camera & selection

- [~] Camera pan (keys/edge) and smoothed zoom (wheel zoom and limits headless-tested; pan/input still needs manual verification)
- [x] Click selection with name label / life bar
- [x] Drag-box multi-selection with Shift-add (reverse drag and click threshold smoke-tested)
- [ ] Control groups (Ctrl+1..9), double-click select same type
- [ ] Camera bounds and minimap click-to-jump

## Phase 2 — Unit commands & pathfinding

- [x] Right-click move (navigation path following)
- [x] Right-click work on resource source (4 slots)
- [ ] Migrate to `NavigationAgent2D` + avoidance
- [ ] Formation / group movement, stop, patrol, attack-move
- [ ] Collision layers cleanup, walkable areas for terrain (WIP: `WalkableArea`)

## Phase 3 — Resource economy

- [~] Gathering at sources (carry flag only)
- [ ] Deliver to town center, per-resource counters in HUD (wood, food, stone, gold)
- [ ] Depleting sources, new source types
- [ ] Population cap and upkeep

## Phase 4 — Buildings & production

- [x] Town center: select, shelter units, spawn "brave"
- [~] Pop sheltered units (currently destroys them)
- [ ] Building placement with ghost preview and costs
- [ ] Construction by workers; building types (house, farm, barracks, temple)
- [ ] Production queues and rally points
- [ ] Tech / upgrades; temple "discovery" mechanic (hidden temples theme)

## Phase 5 — Combat

- [~] Unit `life` / `attack` values (unused)
- [ ] Attack, damage, death, health bars wired
- [ ] Unit roles (worker, melee, ranged, healer/shaman)
- [ ] Building damage and destruction

## Phase 6 — Fog of war & vision

- [ ] Per-unit vision radius
- [ ] Explored / visible / hidden states
- [ ] Hidden temples revealed by exploration

## Phase 7 — AI opponent & game rules

- [ ] Simple AI: economy, build order, attack waves
- [ ] Difficulty levels
- [ ] Win/lose conditions, game over screen
- [ ] Skirmish setup (faction, map, start resources)

## Phase 8 — UI / HUD

- [x] Main menu, load list, exit-to-menu dialog
- [x] Dynamic command buttons for selection
- [ ] Resource bar, minimap, selection info panel
- [ ] Tooltips, hotkeys, pause menu, settings (keys, volume, resolution)
- [ ] Save / load game (JSON in `user://saves`)

## Phase 9 — Maps & campaign

- [~] Single hard-coded `Main.tscn`
- [ ] Map data format / generation, multiple skirmish maps
- [ ] Campaign missions with objectives and story (temple quest)
- [ ] Map/scenario editor (optional)

## Phase 10 — Audio & polish

- [ ] Music, unit acknowledgements, combat/building SFX
- [ ] Animations (walk, work, attack), particles, selection feedback
- [ ] Performance pass (many units), CI and automated tests
- [ ] Packaging and release (itch.io / Steam)

## Phase 11 — Multiplayer (optional)

- [ ] Deterministic simulation / command-based networking
- [ ] LAN / online lobby, 1v1 and co-op vs AI
