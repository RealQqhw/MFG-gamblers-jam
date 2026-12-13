extends Node2D

const center = Vector2(576, 324)

@onready var crank = $Crank
@onready var paralax1 = $ParalaxBG1
@onready var paralax2 = $ParalaxBG2

var old_pos_1
var old_pos_2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	old_pos_1 = paralax1.position
	old_pos_2 = paralax2.position
	print(load("res://assets/sounds/music/lock and key full.mp3"))
	MusicManager.start_music(load("res://assets/sounds/music/lock and key full.mp3"))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _input(event: InputEvent) -> void:
	if event is InputEventMouse:
		var mouse_pos = event.position-center
		paralax1.position = mouse_pos*0.1+old_pos_1
		paralax2.position = mouse_pos*0.01+old_pos_2

func _process(delta: float) -> void:
	if abs(crank.rotation) > 3*PI:
		Level.change_level("res://scenes/misc/cutscene.tscn")
		MusicManager.cut_music()
