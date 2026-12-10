extends CharacterBody2D

const SPEED = 8000.0
const JUMP_VELOCITY = -2500.0
const GRAVITY = 10000

const tile_size = 360

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var detectors = $ExtensionDetectors

var extension_template = preload("res://scenes/elements/player/extension/extension.tscn")

enum State {GROUNDED, JUMPING, FALLING}

var current_state := State.FALLING

var extension_positions = [Vector2(0, 0)]

var use_extension: bool

var time_jumping = 0.0

func _unhandled_input(event: InputEvent) -> void:

	if Input.is_action_pressed("shift"):
		var extend_direction: Vector2i
		if event.is_action_pressed("jump"):
			extend_direction = Vector2i(0, -1)
		elif event.is_action_pressed("left"):
			extend_direction = Vector2i(-1, 0)
		elif event.is_action_pressed("right"):
			extend_direction = Vector2i(1, 0)
		elif event.is_action_pressed("down"):
			extend_direction = Vector2i(0, 1)
		if extend_direction:
			var extension = extension_template.instantiate()
			extension.position = extension_positions[-1]+Vector2(extend_direction*tile_size)
			if extension.position in extension_positions:
				return
			if detectors.get_node(str(Vector2i(extend_direction*tile_size))).has_overlapping_bodies():
				return

			add_child(extension)
			extension_positions.append(extension.position)
			detectors.position = extension.position

func _physics_process(delta: float) -> void:

	match current_state:
		State.GROUNDED:
			horizontal_movement(delta)
			if abs(velocity.x) > 40:
				if velocity.x > 0:
					sprite.flip_h = true
				else:
					sprite.flip_h = false
				#sprite.play("run")
			else:
				#sprite.play("idle")
				pass
			if Input.is_action_pressed("jump") and not Input.is_action_pressed("shift"):
				change_state(State.JUMPING)
			if not is_on_floor():
				change_state(State.FALLING)
		State.FALLING:
			horizontal_movement(delta)
			vertical_movement(delta)
			if is_on_ceiling():
				velocity.y = 1
			if is_on_floor():
				change_state(State.GROUNDED)
		State.JUMPING:
			horizontal_movement(delta)
			velocity.y = JUMP_VELOCITY
			time_jumping += delta
			if velocity.y >= 0 or time_jumping >= 0.2 or Input.is_action_just_released("jump") or is_on_ceiling():
				change_state(State.FALLING)

	move_and_slide()

func horizontal_movement(delta):
	if not Input.is_action_pressed("shift"):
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
			#sprite.play("jump")
		State.FALLING:
			#sprite.play("fall")
			pass
		State.GROUNDED:
			#sprite.play("idle")
			pass
