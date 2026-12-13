extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if $AnimationPlayer:
		$AnimationPlayer.play("play")
	$AnimatedSprite2D.play("default")
	MusicManager.start_music(load("res://assets/sounds/music/intro cutscene audip.mp3"))
	if $AnimationPlayer:
		await $AnimationPlayer.animation_finished
		next()

func next():
	Level.change_level()
	MusicManager.cut_music()
