# Grain & Iron

Grain & Iron is a turn-based strategy game. The Middle Ages are the setting.
The name is a working title.

You control provinces on a 3D campaign map. You collect resources and build
production chains. Later versions will add war, diplomacy, and real-time
battles.

## Status

The project is at an early stage. There is no playable version.
See [docs/progress.md](docs/progress.md) for the current work.

## Requirements

- Godot 4.7 (standard version)
- Git LFS

These tools are optional:

- Node.js 20 or newer, for the Godot MCP server
- VectorCraft and PhotoCraft, for graphics
- Blender, for 3D models

## Open the project

1. Start Godot.
2. Select **Import**.
3. Select the `project.godot` file.

## Run the tests

1. Open a terminal in the project folder.
2. If this is the first time, import the project:

   ```fish
   godot --headless --path . --import
   ```

3. Run the tests:

   ```fish
   godot --headless --path . --script res://tests/run_tests.gd
   ```

The exit code is 0 if all tests pass. The exit code is 1 if a test fails.

## Folders

| Folder | Contents |
|---|---|
| `data/` | Game values, for example goods and buildings |
| `sim/` | Game rules. This code does not use nodes. |
| `campaign/` | 3D campaign map and camera |
| `ui/` | User interface |
| `assets/` | Exported graphics, models, and sounds |
| `art_source/` | Source files for the assets. Godot ignores this folder. |
| `tools/` | Helper scripts that are not part of the game |
| `tests/` | Automatic tests |
| `docs/` | Lessons and progress |

## AI agents

This is a learning project. A person writes the game code.
AI agents give tasks, hints, and reviews.
Agents must obey the rules in [AGENTS.md](AGENTS.md).

The `.mcp.json` file contains the MCP servers. The paths to VectorCraft and
PhotoCraft are for macOS. Change these paths if you use a different system.

PhotoCraft can write only to `art_source/`. Copy its exported files to
`assets/`.

## License

Copyright (C) 2027 Lukas Brauckmann

The source code has the GNU General Public License, version 3.
See [LICENSE](LICENSE).

This license does not apply to the files in `assets/` and `art_source/`, or to
the name of the game. All rights are reserved for these items.

External assets keep their own licenses.
See [assets/CREDITS.md](assets/CREDITS.md).
