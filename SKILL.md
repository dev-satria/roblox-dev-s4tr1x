---
name: roblox-dev-s4tr1x
description: "All-in-one Roblox game development skill by s4tr1x. Covers the full game pipeline (idea, economy, world, systems, QA, launch, live ops), stud-style building in Studio, HTML-first UI/GUI/HUD/shop/menu design, stud simulator systems and .rbxlx/.rbxmx file editing, and VFX/particle effects. Use for ANY Roblox request: making, remaking or continuing a game, building maps, models or props, UI screens, hit/slash/explosion/aura effects, or asking what's next on a game."
---

# Roblox Dev s4tr1x

Compiled and modified by **s4tr1x**. This file is the router; each module holds its own rules,
references, scripts and templates.

## Module map

Read the module's `MODULE.md` first, then only the references the task needs.

| Need | Module |
|---|---|
| Whole game, start to finish: concept, economy, world, systems, audio, QA, launch, live ops | `modules/roblox-game-pipeline/MODULE.md` |
| Building in Studio: maps, houses, props, scenery, rebuilding from a reference image | `modules/studify/MODULE.md` |
| UI: HUD, shop, menu, popup, toast, crate reel, loading, HTML to ScreenGui | `modules/roblox-ui-maker/MODULE.md` |
| Stud simulator: stud-style UI in StarterGui, surface types, stud house, collect/sell/rarity/VIP, editing place files | `modules/stud-simulator/MODULE.md` |
| Effects: hits, slashes, explosions, spells, auras, beams, trails, camera shake, flipbooks | `modules/roblox-vfx/MODULE.md` |

## Routing

1. **Whole-game request** ("make a game", "what's next"): start with the pipeline module.
2. **Narrow request** (only a UI, effect or build): go straight to that module.
3. **Mixed request:** load one module at a time, when its phase starts.
4. Where a module names `studify`, `roblox-ui-maker` or `roblox-vfx` as a companion skill, it means
   the folder of that name under `modules/`.
5. Inside a module, `SK` is that module's folder; `references/`, `scripts/` and `templates/` paths
   are relative to it.
6. Read the module's `LESSONS.md` when it has one. It wins over the rest of that module.

## Shared defaults

For stud simulator games, or when working on place files without a Studio connection, the
`stud-simulator` module wins over these defaults.

- Stud style unless the brief or a reference says otherwise.
- Effects are particles, not 3D objects.
- UI is HTML first; icons only from the developer's one licensed icon pack; no emojis.
- Verify with screenshots and measurements before showing the developer.
- Ask before spending (credits, uploads, Robux products) and before anything public.

## Credits and licence

Compiled and modified by s4tr1x. Based on MIT-licensed work by others; see `CREDITS.md`.
