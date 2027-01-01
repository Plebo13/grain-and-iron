extends SceneTree
## Makes the height map for the test map.
## Run it from the project folder:
## godot --headless --path . --script res://tools/generate_height_map.gd
##
## Black is the lowest height. White is the highest height.
## 101 points make 100 cells. Thus one pixel is equal to one meter.

const SIZE: int = 101
const MAP_SEED: int = 7
const OUTPUT_PATH: String = "res://assets/maps/height_map.png"


func _initialize() -> void:
	var hills: FastNoiseLite = _make_noise(MAP_SEED, 0.03)
	var ridges: FastNoiseLite = _make_noise(MAP_SEED + 1, 0.02)
	ridges.fractal_type = FastNoiseLite.FRACTAL_RIDGED

	var image: Image = Image.create_empty(SIZE, SIZE, false, Image.FORMAT_L8)
	for y: int in SIZE:
		for x: int in SIZE:
			var hill: float = (hills.get_noise_2d(x, y) + 1.0) / 2.0
			var ridge: float = (ridges.get_noise_2d(x, y) + 1.0) / 2.0
			# Mountains are only in the north. The south has plains.
			var north: float = smoothstep(0.65, 0.1, float(y) / (SIZE - 1))
			var height: float = 0.25 * hill + 0.85 * north * ridge * ridge
			height = clampf(height, 0.0, 1.0)
			image.set_pixel(x, y, Color(height, height, height))

	var error: Error = image.save_png(OUTPUT_PATH)
	if error != OK:
		printerr("Cannot save the height map. Error: ", error_string(error))
	quit(0 if error == OK else 1)


func _make_noise(noise_seed: int, frequency: float) -> FastNoiseLite:
	var noise: FastNoiseLite = FastNoiseLite.new()
	noise.seed = noise_seed
	noise.frequency = frequency
	noise.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	return noise
