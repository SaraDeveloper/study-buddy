# Third-party skills in `.claude/skills/`

The skills in `.claude/skills/` are copied, unmodified, from two open-source
libraries. They were copied on 2026-12-30.

## GodotPrompter — MIT

- Source: https://github.com/jame581/GodotPrompter
- Version: 1.19.0, commit `c44b1fef14b518d203d1ac6fb47d3d6b0e97dd3b`
- License: `LICENSE-GodotPrompter.txt`
- Skills (37): 2d-essentials, 3d-essentials, ai-navigation, animation-system, assets-pipeline,
  audio-system, camera-system, component-system, dependency-injection, event-bus,
  export-pipeline, gdscript-advanced, gdscript-patterns, godot-brainstorming,
  godot-code-review, godot-debugging, godot-grill, godot-optimization,
  godot-project-setup, godot-testing, godot-ui, hud-system, input-handling,
  localization, math-essentials, mobile-development, particles-vfx,
  physics-system, player-controller, rendering-pipeline, resource-pattern,
  responsive-ui, save-load, scene-organization, shader-basics, state-machine,
  tween-animation

Not copied, available in the source if the game needs them later:
ability-system, inventory-system, dialogue-system,
procedural-generation, multiplayer-basics, multiplayer-sync, dedicated-server,
multithreading, web-export, web-services, xr-development, gdextension,
addon-development, csharp-godot, csharp-signals, godot-mentor, and the addon
skills (beehave, limboai, dialogue-manager, phantom-camera, popochiu, terrain3d).

## awesome-gamedev-agent-skills — Apache-2.0

- Source: https://github.com/gamedev-skills/awesome-gamedev-agent-skills
- Commit `87a50afff22be42be0deb8f60c85fac1189794e4` (after release 3.1.0)
- License: `LICENSE-awesome-gamedev-agent-skills.txt`,
  notice: `NOTICE-awesome-gamedev-agent-skills.txt`
- Skills (6): godot-nodes-scenes, godot-gdscript-headless-testing, game-feel,
  level-design, game-docs, prototype-fast

Not copied, available in the source: steam-publish, itch-publish, game-ui-ux,
game-ai, save-systems, create-game-assets, and genre skills (fps-shooter,
platformer, puzzle, roguelike, rpg, survival-crafting, tower-defense, card-game).

## Updating

Clone the source repository, copy the skill folder over the one here, and update
the commit above. Read what changed before copying: a skill is instructions
that the agent follows.
