# roblox-dev-s4tr1x

A Roblox game development skill for AI coding agents, compiled and modified by **s4tr1x**.
It contains text, scripts, and sample files so you can review everything before using it.

## Install

```bash
git clone [https://github.com/dev-satria/roblox-dev-s4tr1x](https://github.com/dev-satria/roblox-dev-s4tr1x) ~/.claude/skills/roblox-dev-s4tr1x
```

For other AI tools: grant access to this repo, then ask it to read `SKILL.md` first.

## Example Prompts

- "Using roblox-dev-s4tr1x, create a stud-style shop UI in StarterGui."
- "Fix this .rbxlx file: collecting a stud should put it in the Backpack."
- "Build a stud shop like the house example."
- "Create an explosion effect for an ultimate skill."

## Contents

| Module | Purpose | What You'll Learn |
|---|---|---|
| `roblox-game-pipeline` | Taking a game from idea to release | stages, economy, QA, launch |
| `studify` | Stud-style building | materials, surfaces, grids, z-fighting |
| `roblox-ui-maker` | UI, HUD, shops | style, layout patterns, verification |
| `stud-simulator` | Simulators and editing place files | StarterGui UI, rarity, VIP, XML pitfalls |
| `roblox-vfx` | Visual effects | particles, timing, textures |

Start with [`SKILL.md`](SKILL.md) for the module map, learning order, and shared rules.

## Requirements

Some workflows in the pipeline, UI, and VFX modules use Roblox Studio MCP, Python, or Node.
Even without them, the modules can still be used as guides. File checker:

```bash
python modules/stud-simulator/tools/check_place.py game.rbxlx
```

## License and Credits

- Code and docs: MIT (`LICENSE`), based on third-party work noted in `CREDITS.md` and `LICENSES/`.
- `Basic_UI_Pack.rbxmx` is **not** part of this repo's MIT license. Icons by AlgerDev: free for personal and commercial games, not to be resold separately. The HUD kit inside is by UIverse.
- UIverse-style UI assets and @gvesster icons referenced in `stud-simulator` must be credited in-game.
