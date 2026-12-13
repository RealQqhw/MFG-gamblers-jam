extends Node2D

@onready var timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if timer:
		timer.timeout.connect(next)
	$AnimatedSprite2D.play("default")
	MusicManager.start_music(load("res://assets/sounds/music/intro cutscene audip.mp3"))

func next():
	Level.change_level()
	MusicManager.cut_music()
