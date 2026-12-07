extends CharacterBody2D


const SPEED = 150
const JUMP_VELOCITY = -300.0         # Negative = up. About 3 tiles high.
const DOUBLE_JUMP_VELOCITY = -250.0  # The air jump is a little weaker.
const MAX_AIR_JUMPS = 1              # 1 = double jump. 2 = triple jump, etc.

var air_jumps_left = 0      # How many jumps we have left while in the air.
var did_double_jump = false # Used to pick the double jump animation.


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Touching the ground gives our air jumps back.
	if is_on_floor():
		air_jumps_left = MAX_AIR_JUMPS
		did_double_jump = false

	# Handle jump (uses our own "jump" action from the Input Map).
	if Input.is_action_just_pressed("jump"):
		if is_on_floor():
			velocity.y = JUMP_VELOCITY            # normal jump
		elif air_jumps_left > 0:
			velocity.y = DOUBLE_JUMP_VELOCITY     # jump again in mid-air
			air_jumps_left -= 1
			did_double_jump = true

	# Get the input direction: -1 = left, 1 = right, 0 = none.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	# --- Animations (after moving, so they match what actually happened) ---

	# Face the way we're moving. Only change it when a key is held,
	# so the bear keeps facing the same way when it stops.
	if direction > 0:
		$AnimatedSprite2D.flip_h = false
	elif direction < 0:
		$AnimatedSprite2D.flip_h = true

	# Pick which animation to play.
	if not is_on_floor():
		if velocity.y < 0 and did_double_jump:
			$AnimatedSprite2D.play("double_jump")  # going up from the air jump
		elif velocity.y < 0:
			$AnimatedSprite2D.play("jump")  # going up
		else:
			$AnimatedSprite2D.play("fall")  # coming down
	elif direction != 0:
		$AnimatedSprite2D.play("run")
	else:
		$AnimatedSprite2D.play("idle")
