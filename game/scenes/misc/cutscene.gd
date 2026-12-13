extends Node2D

@onready var timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.timeout.connect(next)
	$AnimatedSprite2D.play("default")

func next():
	Level.change_level()
