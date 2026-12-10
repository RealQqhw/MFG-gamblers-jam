extends Node2D

@onready var raycast = $RayCast2D

func _physics_process(delta: float) -> void:
	print(raycast.get_collider())
