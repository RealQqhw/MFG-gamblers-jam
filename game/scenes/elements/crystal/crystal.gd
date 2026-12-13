extends Area2D

@onready var collision = $CollisionShape2D

func _ready() -> void:
	body_entered.connect(trigger)
	Level.restart.connect(restart)

func trigger(_body):
	Level.reset_extensions.emit()
	collision.set_deferred("disabled", true)
	visible = false

func restart():
	collision.disabled = false
	visible = true
