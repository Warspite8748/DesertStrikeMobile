# Desert Strike Mobile

A top-down tug-of-war game inspired by the classic **Desert Strike** custom map from StarCraft 2 Arcade (and its evolution Direct Strike).

## Concept
- Build production structures in your base to spawn AI-controlled unit waves.
- Units automatically march across the desert battlefield to attack the enemy base.
- Manage economy (minerals + gas income enhancers that pause income temporarily).
- Counter the enemy's unit composition for strategic depth.
- Destroy the enemy's main temple / silo to win.
- Top-down view aiming for SC2-like unit styles, effects, and playability.

## Tech Stack
- **Godot 4** (GDScript) — excellent for 2D/3D games and easy mobile export
- Targets iOS and Android
- Single-player vs AI first; multiplayer later

## How to Run / Build
1. Install [Godot 4.x](https://godotengine.org/download) (Standard version is fine)
2. Clone this repo: `git clone https://github.com/Warspite8748/DesertStrikeMobile.git`
3. Open the project in Godot Editor
4. Press **F5** to run the prototype
5. For mobile: Use Project → Export, set up Android/iOS templates

## Current Status
**Prototype** — Core loop in development:
- Resource system (minerals + gas)
- Building placement
- Unit spawning & AI pathing/combat
- Desert battlefield
- Win/lose conditions

## Roadmap
- [ ] Full unit roster with counters (Terran/Zerg/Protoss inspired)
- [ ] Visual polish matching SC2 style (sprites, particles, effects)
- [ ] Balance tuning for fun
- [ ] Touch controls optimized for mobile
- [ ] More maps / modes
- [ ] Multiplayer

## Credits
Inspired by the legendary Desert Strike / Direct Strike maps from the StarCraft 2 Arcade community.
