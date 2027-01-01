extends Node3D

@export var camera_speed: float = 6.0
@export var map_limit: float = 10.0
@export var rotation_speed: float = 45.0
@export var zoom_step: float = 1.0
@export var zoom_min: float = 5.0
@export var zoom_max: float = 30.0

@onready var camera: Camera3D = $Camera3D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var direction: Vector2 = Input.get_vector("camera_left", "camera_right", "camera_forward", "camera_backward")
	var world_direction: Vector3 = basis * Vector3(direction.x, 0, direction.y)
	position += world_direction * camera_speed * delta
	position.x = clampf(position.x, -map_limit, map_limit)
	position.z = clampf(position.z, -map_limit, map_limit)
	
	var rotation_delta: float = Input.get_axis("camera_rotate_left", "camera_rotate_right")
	rotation_degrees += Vector3(0, rotation_delta * rotation_speed * delta, 0)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("camera_zoom_in"):
		zoom(-zoom_step)
	elif event.is_action_pressed("camera_zoom_out"):
		zoom(zoom_step)
		
func zoom(step: float) -> void:
	var new_length: float = step + camera.position.length()
	if new_length >= zoom_min and new_length <= zoom_max:
		camera.position = new_length * camera.position.normalized()
