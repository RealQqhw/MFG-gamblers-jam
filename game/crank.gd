extends Node2D

@onready var drag_detector = $Area2D
var dragged = false
var rotation_velocity = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	drag_detector.input_event.connect(on_input_event)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if dragged:
		var wanted_angle = (get_viewport().get_mouse_position() - position).angle() + PI/2
		rotation_velocity += angle_difference(rotation, wanted_angle)*delta*20

	rotation += rotation_velocity * delta
	rotation_velocity *= pow(0.01, delta)
	rotation = wrapf(rotation, -PI,  PI)
	print(rotation)

func on_input_event(viewport: Node, event: InputEvent, shape_idx: int):
	if event is InputEventMouseButton:
		if event.button_index == 1 and event.pressed == true:
			dragged = true

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == 1 and event.pressed == false and dragged == true:
			dragged = false
