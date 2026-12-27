roblox-dev-s4tr1x

A Roblox game development skill for AI coding agents, created and customized by s4tr1x.

This repository contains text, scripts, and example files that can be reviewed before use.

Installation

git clone https://github.com/dev-satria/roblox-dev-s4tr1x ~/.claude/skills/roblox-dev-s4tr1x

For other AI agents: Give the agent access to this repository and ask it to read "SKILL.md" first.

Example Prompts

- "Use roblox-dev-s4tr1x to create a stud-style shop UI in StarterGui."
- "Fix this .rbxlx file: collected studs should be added to the player's Backpack."
- "Build a stud-themed shop based on the example house."
- "Create a visual explosion effect for an ultimate ability."

Modules

Module| Purpose| Topics Covered
"roblox-game-pipeline"| Game development from concept to release| Development stages, economy, QA, and launch
"studify"| Stud-style building| Materials, surfaces, grids, and z-fighting
"roblox-ui-maker"| UI, HUD, and shop creation| Visual styles, layout patterns, and verification
"stud-simulator"| Simulator development and place file editing| StarterGui UI, rarity systems, VIP features, and XML pitfalls
"roblox-vfx"| Visual effects| Particles, timing, and textures

Start with ""SKILL.md"" (SKILL.md). It contains the module overview, recommended learning order, and shared guidelines.

Requirements

Some workflows in the pipeline, UI, and VFX modules require Roblox Studio MCP, Python, or Node.js.

Without these tools, the modules can still be used as development guides.

To validate a place file, run:

python modules/stud-simulator/tools/check_place.py game.rbxlx

License and Credits

- Code and documentation are licensed under the MIT License ("LICENSE"), based on third-party work documented in "CREDITS.md" and "LICENSES/".
- "Basic_UI_Pack.rbxmx" is not covered by this repository's MIT License. Its icons were created by AlgerDev and are free for personal and commercial games, but cannot be resold separately. The HUD kit included in the pack is by UIverse.
- UIverse-style UI assets and icons by @gvesster referenced in "stud-simulator" must be credited in your game.
