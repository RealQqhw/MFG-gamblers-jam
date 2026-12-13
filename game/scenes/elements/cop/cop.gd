extends Node2D

@onready var raycast = $RayCast2D

func _ready() -> void:
	$Area2D.area_entered.connect(die)
	Level.restart.connect(restart)

func _physics_process(_delta: float) -> void:
	if raycast.get_collider() is CharacterBody2D:
		Level.restart_level()

func die(_area):
	raycast.enabled = false
	visible = false

func restart():
	raycast.enabled = true
	visible = true
