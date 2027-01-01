extends MeshInstance3D

@export var height_map: Texture2D
@export var point_count: int = 3
@export var max_height: float = 10.0

func _ready() -> void:
	var surface: SurfaceTool = SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	
	var offset: float = (point_count - 1) / 2.0
	var image: Image = height_map.get_image()
	
	for z: int in point_count:
		for x: int in point_count:
			var brightness: float = image.get_pixel(x, z).r * max_height
			surface.add_vertex(Vector3(x - offset, brightness, z - offset))
			
	for z: int in point_count - 1:
		for x: int in point_count - 1:
			var top_left: int = z * point_count + x
			var top_right: int = top_left + 1
			var bottom_left: int = top_left + point_count
			var bottom_right: int = bottom_left + 1

			surface.add_index(top_left)
			surface.add_index(top_right)
			surface.add_index(bottom_left)
			surface.add_index(top_right)
			surface.add_index(bottom_right)
			surface.add_index(bottom_left)

	surface.generate_normals()
	mesh = surface.commit()
