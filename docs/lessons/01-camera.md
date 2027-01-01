# Lesson 1: Strategy camera

## Goal

Make a camera that moves above the map, as in a Total War campaign.
You will use this camera in all later lessons.

## New concepts

| Concept | Short explanation |
|---|---|
| Node | The basic unit in Godot. Each node has one job. |
| Scene | A tree of nodes that you save as a file. You can use a scene in other scenes. |
| Transform | The position, rotation, and scale of a 3D node. A child node moves with its parent. |
| Input map | A list of named actions. Code uses the action name, not the key. |
| `_process(delta)` | Godot calls this function for each frame. `delta` is the time since the last frame, in seconds. |
| `_unhandled_input(event)` | Godot calls this function for input that the user interface did not use. |
| `@export` | Shows a variable in the editor. You can change the value without a code change. |

## Documentation

- [Nodes and scenes](https://docs.godotengine.org/en/stable/getting_started/step_by_step/nodes_and_scenes.html)
- [Using 3D transforms](https://docs.godotengine.org/en/stable/tutorials/3d/using_transforms.html)
- [Using InputEvent](https://docs.godotengine.org/en/stable/tutorials/inputs/inputevent.html)
- [GDScript exported properties](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_exports.html)

## Before you start

Make the first commit. Then reviews can use the diff.

```fish
git add .
git commit -m "Add project foundation"
git push -u origin main
```

## Task

### Part 1: Test scene

1. Make the scene `campaign/campaign.tscn` with a `Node3D` as the root.
2. Add a large, flat ground.
3. Add some boxes at different positions. They help you to see movement.
4. Add a light.
5. Set this scene as the main scene.

### Part 2: Design

Do this part before you write code. Send your answers to the agent.

1. The camera must move, rotate around a point on the ground, and zoom to this
   point. Which nodes do you need? Which node is the parent of which node?
2. Which node does each movement change?
3. Which values must be `@export` variables?

### Part 3: Code

1. Make the scene `campaign/strategy_camera.tscn` and its script.
2. Add the actions to the input map.
3. Write the code for the three movements.
4. Add the camera scene to the campaign scene.

## Acceptance criteria

- [ ] W, A, S, and D move the camera parallel to the ground.
- [ ] After a rotation, W moves the camera in the direction of view.
- [ ] Diagonal movement is not faster than straight movement.
- [ ] Q and E rotate the camera around the center of the view.
- [ ] The mouse wheel zooms. The zoom has a minimum and a maximum.
- [ ] The camera cannot leave the map area.
- [ ] The speed is the same at 30 FPS and at 120 FPS.
- [ ] The code uses action names, not keys.
- [ ] All variables and functions have static types.

## Optional

- Make the zoom smooth.
- Move the camera faster when it is far from the ground.
- Move the camera when the mouse is at the edge of the window.

## Tests

This lesson has no automatic tests. Use the acceptance criteria.
To test the speed, change **Max FPS** in the project settings.
