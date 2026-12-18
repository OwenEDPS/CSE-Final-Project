extends CharacterBody2D


const SPEED = 150
const JUMP_VELOCITY = -300.0
const DOUBLE_JUMP_VELOCITY = -250.0
const MAX_AIR_JUMPS = 1

var air_jumps_left = 0
var did_double_jump = false
var restarting = false


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if is_on_floor():
		air_jumps_left = MAX_AIR_JUMPS
		did_double_jump = false

	if Input.is_action_just_pressed("jump"):
		if is_on_floor():
			velocity.y = JUMP_VELOCITY
		elif air_jumps_left > 0:
			velocity.y = DOUBLE_JUMP_VELOCITY
			air_jumps_left -= 1
			did_double_jump = true

	if Input.is_action_just_pressed("move_down") and is_on_floor():
		position.y += 2

	if Input.is_action_just_pressed("restart"):
		restart()
		return

	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	if position.y > 100:
		restart()
		return

	# Animations
	if direction > 0:
		$AnimatedSprite2D.flip_h = false
	elif direction < 0:
		$AnimatedSprite2D.flip_h = true

	# Pick which animation to play.
	if not is_on_floor():
		if velocity.y < 0 and did_double_jump:
			$AnimatedSprite2D.play("double_jump")
		elif velocity.y < 0:
			$AnimatedSprite2D.play("jump")
		else:
			$AnimatedSprite2D.play("fall")
	elif direction != 0:
		$AnimatedSprite2D.play("run")
	else:
		$AnimatedSprite2D.play("idle")

func restart() -> void:
	go_to_level(get_tree().current_scene.scene_file_path)


func go_to_level(level_path: String) -> void:
	if restarting:
		return
	restarting = true
	_swap_level.call_deferred(level_path)


# Swap levels in one frame so there's no blank frame
func _swap_level(level_path: String) -> void:
	var tree := get_tree()
	var old_level := tree.current_scene
	var new_level: Node = load(level_path).instantiate()
	tree.root.remove_child(old_level)
	old_level.queue_free()
	tree.root.add_child(new_level)
	tree.current_scene = new_level
