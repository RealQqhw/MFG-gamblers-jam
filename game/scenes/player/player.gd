extends CharacterBody2D

const SPEED = 800.0
const JUMP_VELOCITY = -200.0
const GRAVITY = 800

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

enum State {GROUNDED, JUMPING, FALLING}

var current_state := State.FALLING

var time_jumping = 0.0

func _physics_process(delta: float) -> void:

	match current_state:
		State.GROUNDED:
			horizontal_movement(delta)
			if abs(velocity.x) > 40:
				if velocity.x > 0:
					sprite.flip_h = true
				else:
					sprite.flip_h = false
				sprite.play("run")
			else:
				sprite.play("idle")
			if Input.is_action_pressed("jump"):
				change_state(State.JUMPING)
			if not is_on_floor():
				change_state(State.FALLING)
		State.FALLING:
			horizontal_movement(delta)
			vertical_movement(delta)
			if is_on_floor():
				change_state(State.GROUNDED)
		State.JUMPING:
			horizontal_movement(delta)
			velocity.y = JUMP_VELOCITY
			time_jumping += delta
			if velocity.y >= 0 or time_jumping >= 0.2 or Input.is_action_just_released("jump"):
				change_state(State.FALLING)

	move_and_slide()

func horizontal_movement(delta):
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x += direction * SPEED * delta
	velocity.x *= pow(0.01, delta)

func vertical_movement(delta):
	velocity.y += GRAVITY*delta

func change_state(state):
	current_state = state
	match state:
		State.JUMPING:
			time_jumping = 0.0
			sprite.play("jump")
		State.FALLING:
			sprite.play("fall")
		State.GROUNDED:
			sprite.play("idle")
