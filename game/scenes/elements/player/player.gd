extends CharacterBody2D

const SPEED = 8000.0
const JUMP_VELOCITY = -2700.0
const GRAVITY = 10000

const tile_size = 360

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var detectors = $ExtensionDetectors
@onready var audio = $AudioStreamPlayer

var extension_template = preload("res://scenes/elements/player/extension/extension.tscn")
var tick = 0

enum State {GROUNDED, JUMPING, FALLING}

var current_state := State.FALLING

var extension_positions = [Vector2(0, 0), Vector2(0, -360)]
@onready var extensions = [$Extension]
var extend_direction: Vector2i
var times_extended = 0

var time_jumping = 0.0

var old_self

func _ready() -> void:
	Level.restart.connect(restart)
	Level.reset_extensions.connect(reset_extensions)
	old_self = self.duplicate()
	$Extension.get_node("Sprite2D").texture = load("res://assets/player/extension_end.png")


func reset_extensions():
	for extension in extensions:
		if extension not in [$Extension]:
			extension.queue_free()
			extension.get_node("CPUParticles2D").emitting = true
	extension_positions = [Vector2(0, 0), Vector2(0, -360)]
	extensions = [$Extension]
	detectors.position = Vector2(0, -360)
	$Extension.get_node("Sprite2D").texture = load("res://assets/player/extension_end.png")

func restart():
	Level.get_tilemap().add_child(old_self)
	queue_free()

func _unhandled_input(event: InputEvent) -> void:

	if event.is_action_pressed("restart"):
		Level.restart_level()

	if Input.is_action_pressed("shift"):
		extend_direction = Vector2i(0,0)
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

			extension.get_node("Sprite2D").texture = load("res://assets/player/extension_end.png")

			extension.position = extension_positions[-1]+Vector2(extend_direction*tile_size)
			if extension.position in extension_positions:
				return
			if detectors.get_node(str(Vector2i(extend_direction*tile_size))).has_overlapping_bodies():
				return
			if times_extended >= 11:
				return

			extension.rotation = atan2(extend_direction.y, extend_direction.x)+PI/2
			sprite.play("extend")

			if extension.rotation != extensions[-1].rotation:
				if angle_difference(extension.rotation, extensions[-1].rotation) > 0:
					extensions[-1].get_node("Sprite2D").flip_h = true
				else:
					extensions[-1].get_node("Sprite2D").flip_h = false
				extensions[-1].get_node("Sprite2D").texture = load("res://assets/player/extension_turn.png")
			else:
				extensions[-1].get_node("Sprite2D").texture = load("res://assets/player/extension.png")

			add_child(extension)
			extension_positions.append(extension.position)
			extensions.append(extension)
			detectors.position = extension.position
			times_extended += 1
			Level.get_camera().get_node("AnimatedSprite2D").play(str(times_extended))

			extension.get_node("CPUParticles2D").emitting = true

func _physics_process(delta: float) -> void:
	tick += 1

	match current_state:
		State.GROUNDED:
			horizontal_movement(delta)
			if abs(velocity.x) > 10:
				if tick % 40 == 0:
					$Footstep.play()
				if velocity.x > 0:
					sprite.flip_h = false
				else:
					sprite.flip_h = true
				sprite.play("run")
			else:
				if sprite.is_playing() and sprite.animation == "run":
					sprite.play("idle")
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
				$FallSound.play()
			if velocity.x > 0:
				sprite.flip_h = false
			else:
				sprite.flip_h = true
		State.JUMPING:
			horizontal_movement(delta)
			velocity.y = JUMP_VELOCITY
			time_jumping += delta
			if velocity.y >= 0 or time_jumping >= 0.3 or Input.is_action_just_released("jump") or is_on_ceiling():
				change_state(State.FALLING)
			if not sprite.is_playing():
				sprite.play("fall")
			if velocity.x > 0:
				sprite.flip_h = false
			else:
				sprite.flip_h = true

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
			sprite.play("jump")
		State.FALLING:
			sprite.play("fall")
			pass
		State.GROUNDED:
			sprite.play("idle")
			pass
