# Progress

**Current milestone:** M1, economy
**Current lesson:** [1, strategy camera](lessons/01-camera.md)

## Milestones

| Milestone | Contents | Status |
|---|---|---|
| M0 | Foundation | Done |
| M1 | Economy: 12 provinces, 8 goods, roads | In progress |
| M2 | Conquest: 2 AI players, armies, automatic battles | Open |
| M2b | Technical test: 1,000 soldiers in formation | Open |
| M3 | Diplomacy: relations, trade, alliances | Open |
| M4 | Map appearance and sound | Open |
| M5 | Real-time battles | Open |
| M6 | More content, tutorial, demo | Open |

## Lessons for M1

| Lesson | Task | New concepts | Status |
|---|---|---|---|
| 1 | Strategy camera | Nodes, scenes, input map, `_process`, `@export` | In progress |
| 2 | 3D terrain from a height map | `Image`, `ArrayMesh`, normals | Open |
| 3 | Select a province with a click | Raycast, signals, color lookup | Open |
| 4 | Goods and buildings as data | Custom `Resource` classes, `.tres` files | Open |
| 5 | Game state and build command | `RefCounted`, command pattern, tests | Open |
| 6 | End of turn with production chains | Repeatable simulation | Open |
| 7 | Resource bar and province panel | Control nodes, containers, themes | Open |
| 8 | Province borders and highlight | First shader | Open |
| 9 | Roads and shared storage | Graphs, breadth-first search | Open |
| 10 | Population, workers, hunger | Feedback loops in game design | Open |
| 11 | Turn report | Events, clear user interface | Open |
| 12 | Save and load | Serialization, version numbers | Open |
| 13 | Playtest and balance | Analysis with a helper script | Open |

## M1 rules

| Building | Input | Output | Requirement |
|---|---|---|---|
| Woodcutter | – | Wood | Forest |
| Farm | – | Grain | Farmland |
| Quarry | – | Stone | Stone deposit |
| Ore mine | – | Iron ore | Ore deposit |
| Sawmill | Wood | Planks | – |
| Bakery | Grain | Bread | – |
| Smelter | Iron ore, wood | Iron | – |
| Weaponsmith | Iron, planks | Weapons | – |

- Each province has 3 building slots. No province has all deposits.
- The population supplies workers and eats bread. It grows when it has
  sufficient bread. It decreases when it does not.
- Roads connect provinces. Connected provinces share their storage.
  The game saves the goods of each province separately.
- Buildings use goods that are in storage at the start of the turn.
  The game adds new goods at the end of the turn.
- If there are not sufficient goods, building priority sets the sequence.
- The goal is to make a fixed quantity of weapons in as few turns as possible.

## Learning notes

Add one short entry after each lesson: what you learned, and what was
difficult.
