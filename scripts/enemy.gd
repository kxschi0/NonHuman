extends CharacterBody3D

@onready var agent = $NavigationAgent3D

const UPDATE_TIME =  0.1
const SPEED = 1.5
const SMOOTHING_FACTOR = 0.3
const ATTACK_DISTANCE = 0.5

var target
var update_timer := 0.0

func _ready():
	target = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	move_to_agent(delta)

func set_target(pos):
	agent.set_target_position(pos)

func move_to_agent(delta: float, speed: float = SPEED):
	update_timer -= delta
	if update_timer <= 0.0:
		update_timer = UPDATE_TIME
		if not target:
			target = get_tree().get_first_node_in_group("player")
		if target:
			set_target(target.global_position)

	if not is_on_floor():
		velocity += get_gravity() * delta
		move_and_slide()
		return

	if target:
		var distance_to_player = global_position.distance_to(target.global_position)
		if distance_to_player <= ATTACK_DISTANCE:
			velocity = velocity.lerp(Vector3.ZERO, SMOOTHING_FACTOR)
			move_and_slide()
			return

	var next_pos = agent.get_next_path_position()
	var dir = (next_pos - global_position).normalized()
	dir.y = 0

	var current_facing = -global_transform.basis.z
	var new_dir = current_facing.slerp(dir, SMOOTHING_FACTOR).normalized()
	look_at(global_position + new_dir, Vector3.UP)

	velocity = velocity.lerp(dir * speed, SMOOTHING_FACTOR)
	move_and_slide()
