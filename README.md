# study-buddy

A ginger kitten that doubles as your study timer. It studies when you study and
takes breaks when you do. Made for middle and high school students.

<p>
  <img src="docs/screenshots/study.png" width="240" alt="Study time: the kitten looks at an open book under a big timer">
  <img src="docs/screenshots/break.png" width="240" alt="Break time: the kitten naps with its eyes closed">
  <img src="docs/screenshots/settings.png" width="240" alt="Settings for study and break lengths, sound and the corner cat">
</p>

## What it does

- **Study timer.** 25 minutes of study, then a 5 minute break, with a 15 minute
  break after every fourth session. You can change all three lengths.
- **Corner cat.** On desktop, the kitten can sit in a corner of the screen on top of
  your other windows. It runs to the opposite corner when the mouse comes near.
  Hold Alt to click or drag it.
- **Private.** No account and no network calls. Your settings and session counts
  stay on your device.

<img src="docs/screenshots/corner.png" alt="The small corner view: the kitten with its book and a time bubble">

## Run it

There is no ready-made download yet, so the game runs from its source with
[Godot 4.8](https://godotengine.org/).

On Windows:

1. Install Godot: `winget install --id GodotEngine.GodotEngine --exact`
2. Download or clone this repository.
3. Double-click `Start study-buddy.bat`.

You can also open `project.godot` in the Godot editor and press F5. Windows is the
main platform for now; other desktops and Android tablets are planned.

## Controls

Every button works with mouse or touch. There are also shortcuts:

| Action | Keyboard | Gamepad (Xbox names) |
|---|---|---|
| Start, pause or continue | Space | Menu |
| Skip | S | X |
| Switch between window and corner | M | Y |

## What's next

The timer is the first step. Planned next: an egg that hatches into your buddy,
question cards, a focus guard and a "distraction blob" to beat before each test.
The full plan is in [docs/design.md](docs/design.md).

## Development

The game is written in GDScript. If `godot` is on your PATH, run the tests with:

```
godot --headless --path . --import
godot --headless --path . --script res://tests/test_runner.gd
```

To run a sped-up study cycle that saves screenshots to a folder:

```
godot --path . -- --shots=C:/some/folder
```

## License

study-buddy is released under the [MIT License](LICENSE). The cat pictures were made
with ChatGPT.

The Godot skills in `.claude/skills/` come from other projects and keep their own
licenses. See [.claude/third-party/README.md](.claude/third-party/README.md).
