extends Node3D

@onready var head: Node3D = $Camera3D

const MOUSE_SENSITIVITY = 0.002
var camera_pitch := 0.0

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		# Horizontal rotation
		rotate_y(-event.relative.x * MOUSE_SENSITIVITY)

		# Vertical rotation
		camera_pitch -= event.relative.y * MOUSE_SENSITIVITY
		camera_pitch = clamp(camera_pitch, deg_to_rad(-89), deg_to_rad(89))
		head.rotation.x = camera_pitch
