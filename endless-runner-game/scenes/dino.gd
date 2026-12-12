extends CharacterBody2D

const GRAVITY : int = 4200
const JUMP_SPEED : int = -1200
const MAX_JUMPS : int = 2
var jumps_left : int = MAX_JUMPS

func _physics_process(delta):
	velocity.y += GRAVITY * delta

	if is_on_floor():
		jumps_left = MAX_JUMPS
		if not get_parent().game_running:
			$AnimatedSprite2D.play("idle")
		elif Input.is_action_pressed("ui_down"):
			$AnimatedSprite2D.play("duck")
		else:
			$AnimatedSprite2D.play("run")
	else:
		$AnimatedSprite2D.play("jump")

	# jump: once from the ground, once more in the air
	if get_parent().game_running and Input.is_action_just_pressed("ui_accept") and jumps_left > 0:
		velocity.y = JUMP_SPEED
		jumps_left -= 1
		#$JumpSound.play()

	move_and_slide()
