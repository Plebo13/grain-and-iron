# Lesson 2: 3D terrain from a height map

## Goal

Replace the flat ground with terrain that has mountains and plains.
The shape comes from the image `assets/maps/height_map.png`.

## New concepts

| Concept | Short explanation |
|---|---|
| Height map | A grayscale image. Black is low. White is high. |
| Vertex | A point in 3D space. |
| Triangle | Three vertices. All 3D surfaces are made of triangles. |
| Mesh | A group of triangles. |
| Index | The number of a vertex. Triangles can share vertices by index. |
| Normal | The direction that a surface faces. Light uses it. |
| `SurfaceTool` | A Godot class that builds a mesh step by step. |

## Documentation

- [Using the SurfaceTool](https://docs.godotengine.org/en/stable/tutorials/3d/procedural_geometry/surfacetool.html)
- [Image](https://docs.godotengine.org/en/stable/classes/class_image.html)

## The height map

The image has 101 x 101 pixels. Each pixel is one vertex.
The distance between two vertices is 1 m. Thus the terrain is 100 x 100 m.

## Task

Do one step at a time. Start the game after each step.

### Step 1: One triangle

1. Make the scene `campaign/terrain.tscn` with a `MeshInstance3D` as the root.
   Give it the name `Terrain`.
2. Attach the script `campaign/terrain.gd`.
3. Use this example to show one triangle:

   ```gdscript
   extends MeshInstance3D


   func _ready() -> void:
   	var surface: SurfaceTool = SurfaceTool.new()
   	surface.begin(Mesh.PRIMITIVE_TRIANGLES)

   	surface.add_vertex(Vector3(0, 0, 0)) # Index 0
   	surface.add_vertex(Vector3(1, 0, 0)) # Index 1
   	surface.add_vertex(Vector3(0, 0, 1)) # Index 2

   	surface.add_index(0)
   	surface.add_index(1)
   	surface.add_index(2)

   	surface.generate_normals()
   	mesh = surface.commit()
   ```

4. Add the terrain scene to the campaign scene. Hide the old `Ground`.

The sequence of the indices is important. Seen from above, the sequence must
be clockwise. If it is not, you can see the triangle only from below.

### Step 2: One square

Add a fourth vertex and a second triangle. Together they make a square.

### Step 3: A flat grid

1. Use two loops to add 101 x 101 vertices.
2. Use two loops to add two triangles for each of the 100 x 100 cells.
3. Put the center of the grid at `(0, 0, 0)`.

### Step 4: Heights

1. Add an `@export` variable for the height map. The type is `Texture2D`.
2. Get the image with `get_image()`.
3. Read the brightness of a pixel with `get_pixel(x, y).r`.
   The result is a value from 0 to 1.
4. Use this value for the height. Add an `@export` variable for the maximum
   height. Start with 10 m.

### Step 5: Finish

1. Give the terrain a material with a color.
2. Delete the old `Ground` and the boxes.
3. Change `map_limit` of the camera to agree with the new map size.

## Acceptance criteria

- [ ] The terrain is 100 x 100 m. Its center is at `(0, 0, 0)`.
- [ ] Mountains are in the north (negative Z). Plains are in the south.
- [ ] You can see the terrain from above.
- [ ] Slopes have light and dark sides.
- [ ] You can change the maximum height in the Inspector.
- [ ] The camera can move to all edges of the map.
- [ ] All variables and functions have static types.

## Optional

- Calculate the grid size from the image size.
- Show low areas and high areas in different colors.

## Tests

This lesson has no automatic tests. Use the acceptance criteria.
