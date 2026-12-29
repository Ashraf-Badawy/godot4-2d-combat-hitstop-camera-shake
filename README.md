# Godot 4 2D Combat Hit-Stop, Trauma Camera Shake & Boss Shaders (MIT Addon)

Drop-in **Godot 4.x** plugin by **PixelForgeFX** adding instant 2D combat game feel (100% Handmade, Zero AI).

## What Is Included
- `addons/pixelforgefx_combat_juice/scripts/boss_combat_juice_controller.gd`: `BossCombatJuiceController` node with squared trauma `Camera2D` shake and async `Engine.time_scale` Hit-Stop frames.
- `addons/pixelforgefx_combat_juice/shaders/boss_hit_flash_dissolve.gdshader`: Pixel-grid Hit-Flash & glowing Dissolve shader for `Sprite2D`.
- `addons/pixelforgefx_combat_juice/shaders/gold_shimmer.gdshader`: Animated diagonal golden shimmer shader for loot, cards, and UI.

## Quick Usage
1. Copy `addons/pixelforgefx_combat_juice` into your Godot 4 project and enable it under `Project -> Project Settings -> Plugins`.
2. Add a `BossCombatJuiceController` node, assign your `Camera2D`, and call `trigger_impact(0.55, 0.05)` on hits or boss attacks.

## Full Pro VFX, Shaders & Audio Suites
- **2D RPG Boss Spells, Combat VFX & Audio Pro Suite (25% OFF code `BOSS25`):** https://ashrafian510.gumroad.com/l/reqbdp
- **Godot 4 Complete Cozy Farming & Town RPG Template (25% OFF code `COZY25`):** https://ashrafian510.gumroad.com/l/segbbx
- **itch.io Ultimate 15-Pack Pixel Art Mega Bundle ($4.99):** https://itch.io/s/242194/ultimate-indie-dev-mega-bundle-15-packs-vfx-ui-sfx

## License
MIT License — free for commercial and non-commercial Godot 4 games.
