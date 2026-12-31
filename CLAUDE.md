# study-buddy

A study game for middle and high school students: a flat 2D animal buddy that
doubles as the study timer. Windows first; other desktops and Android tablets later.
The agreed design and build order are in `docs/design.md`: read it before planning.

- The buddy sits in a corner over other windows on desktop only. Everything else
  must also work in the normal window, which is all that tablets get.
- Student data stays on the device: no account, no network calls.
- Engine: Godot 4 (free and open source). Prefer free, open-source tools and addons.
- Language: GDScript. C# export to mobile is still experimental in Godot, so do not use C#.
- Every feature must work with touch and with keyboard, mouse and gamepad, and
  must run within a mobile frame budget.

## GodotPrompter

Godot skills are in `.claude/skills/`. Their sources and licenses are in
`.claude/third-party/README.md`.

Invoke the matching skill before building a new Godot system. To change or
extend an existing system, follow the project's code. This applies to all
agents, subagents and sessions working in this repository.

The skills are plain project skills, so their names have no plugin prefix:
where a skill's text says `godot-prompter:player-controller`, invoke
`player-controller`. A skill that the text names but that is not in
`.claude/skills/` (for example `godot-mentor`) is not installed: skip that step.
