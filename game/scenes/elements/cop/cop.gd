extends Node2D

@onready var raycast = $RayCast2D
@onready var sprite = $AnimatedSprite2D

func _ready() -> void:
	$Area2D.area_entered.connect(die)
	Level.restart.connect(restart)

func _physics_process(_delta: float) -> void:
	if raycast.get_collider() is CharacterBody2D:
		sprite.play("alert")
		await get_tree().create_timer(0.1).timeout
		if visible:
			Level.restart_level()
			$AudioStreamPlayer.play()

func die(_area):
	raycast.enabled = false
	sprite.play("die")
	$PointLight2D.visible = false
	await sprite.animation_finished
	visible = false

func restart():
	raycast.enabled = true
	visible = true
	$PointLight2D.visible = true
	sprite.play("default")
