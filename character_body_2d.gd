extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -300.0

const MAX_LIVES = 5
var remaining_lives := MAX_LIVES
var spawned_clones: Array[Node2D] = []

var spawn_position: Vector2
const FALL_LIMIT_Y = 500  # Y-position below which the player "dies"

func _ready() -> void:
	# record starting position
	spawn_position = global_position

func _physics_process(delta: float) -> void:
	# gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# move left/right
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	# Press R to spawn a stationary clone
	if Input.is_action_just_pressed("respawn"):
		spawn_stationary_clone()

	# Check if player fell off the map
	if global_position.y > FALL_LIMIT_Y:
		reset_player()

func spawn_stationary_clone() -> void:
	# Only spawn if lives remain
	if remaining_lives > 0:
		var clone := duplicate()
		clone.name = "%s_platform_%d" % [name, Time.get_ticks_msec()]
		if clone is Node2D:
			clone.global_position = global_position
		clone.set_script(null)  # make clone inert
		get_parent().add_child(clone)
		spawned_clones.append(clone)

		remaining_lives -= 1

		# If no lives left, reset player and remove clones
		if remaining_lives <= 0:
			reset_player()

func reset_player() -> void:
	# Reset position
	global_position = spawn_position
	velocity = Vector2.ZERO

	# Remove all clones
	for clone in spawned_clones:
		if clone.is_inside_tree():
			clone.queue_free()
	spawned_clones.clear()

	# Reset lives
	remaining_lives = MAX_LIVES
