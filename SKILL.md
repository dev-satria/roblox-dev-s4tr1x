---
name: roblox-dev-s4tr1x
description: "Complete Roblox game development skill by s4tr1x: game pipeline (ideas, economy, systems, QA, release), stud-style building, UI/HUD/shop/menus, stud simulator games, editing .rbxl/.rbxlx/.rbxmx files, and VFX. Use for ALL Roblox or Luau requests: creating, continuing, or fixing games, maps, models, UI, effects, or asking for next steps."
---

# Roblox Dev s4tr1x

This file is the router. Don't read every module: pick one, read its `MODULE.md`,
and then only the references you need.

## Choose a Module

| Request | Read First | Then Learn As Needed |
|---|---|---|
| Building a game from scratch, "what's next?" | `modules/roblox-game-pipeline/MODULE.md` | `references/rules.md`, `references/gotchas.md`, `templates/GAME.md` |
| Maps, houses, props, scenery | `modules/studify/MODULE.md` | `references/style-notes.md`, `references/INDEX.md` |
| UI: HUD, shop, menu, popup, loading | `modules/roblox-ui-maker/MODULE.md` | `LESSONS.md`, `STYLE.md`, `PATTERNS.md`, `templates/` |
| Stud simulator, or editing place files | `modules/stud-simulator/MODULE.md` | `references/{ui,surfaces,building,simulator,pitfalls}.md` |
| Effects: hit, slash, explosion, aura, trail | `modules/roblox-vfx/MODULE.md` | `LESSONS.md`, `references/vfx-design.md`, `references/vfx-craft.md` |

The `references/`, `templates/`, and `scripts/` paths inside a module are relative to that module's folder (`SK`).

## Learning Order (First Time Using This Skill)

1. This file: the shared rules below.
2. `modules/stud-simulator/MODULE.md` and `references/pitfalls.md`: the mistakes that break files most often.
3. `modules/studify/MODULE.md`: stud-style rules (materials, surfaces, grids, z-fighting).
4. `modules/roblox-ui-maker/LESSONS.md`: UI rules.
5. Other modules only when the task calls for them.

After reading, the AI should be able to: create editable UI in StarterGui, build with proper stud
surfaces, write server-validated scripts, and check files before handing them over.

## Sample Assets

| File | Contents | How to Use |
|---|---|---|
| `modules/roblox-ui-maker/templates/Basic_UI_Pack.rbxmx` | 20 UI icons (AlgerDev): `Templates`, `AssetIds`, `DemoGallery`, and `UIverse Main HUD Kit` | Grab IDs from `AssetIds`, copy from `Templates` |
| `modules/stud-simulator/examples/surfaces.rbxmx` | Studs, Inlet, Universal, Weld, and Glue blocks | Surface reference |
| `modules/stud-simulator/examples/stud_house.rbxmx` | Sample stud house | Proportion and color reference |

Large `.rbxmx` files (Basic_UI_Pack is about 5.7 MB): Do NOT read them in full into context. Parse them with a script
and grab only the parts you need.

## Shared Rules

1. Follow the user's requests and references before the skill's defaults.
2. Work on the latest game file; don't overwrite user edits or remove features without saying so.
3. UI should be editable objects in StarterGui; scripts handle logic only.
4. The server validates currency, purchases, and admin permissions.
5. Default stud style: Plastic, surface pattern on all sides, no blinding neon.
6. Effects use particles, not 3D objects. No emojis in UI.
7. Inspect user-submitted models (`require(number)`, `getfenv`, `loadstring`, HttpService).
8. Verify before handing over. If it hasn't been playtested, say so.
9. Ask first before doing anything that costs money (Robux, uploads) or is public.

## When Rules Conflict Across Modules

- Stud simulator or editing files without a Studio connection: `stud-simulator` wins.
- Surfaces: use MaterialVariant if it exists in `MaterialService` (studify); otherwise, use SurfaceType.
- UI: use the HTML-first workflow (ui-maker) if the tools are available; otherwise, build objects directly from `UIKit.luau`.
- Icons: use the user's own packs (including Basic_UI_Pack) before looking elsewhere.

Credits and licenses: see `CREDITS.md`.

## Repo Link and Clone

- Repo link: https://github.com/dev-satria/roblox-dev-s4tr1x
