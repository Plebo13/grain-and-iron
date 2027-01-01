extends Node3D

@export var camera_speed: float = 6.0
@export var rotation_speed: float = 45.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var direction: Vector2 = Input.get_vector("camera_left", "camera_right", "camera_forward", "camera_backward")
	var world_direction: Vector3 = basis * Vector3(direction.x , 0, direction.y ) 
	position += world_direction * camera_speed * delta
	
	var rotation_delta: float = Input.get_axis("camera_rotate_left", "camera_rotate_right")
	rotation_degrees += Vector3(0, rotation_delta * rotation_speed * delta, 0)
