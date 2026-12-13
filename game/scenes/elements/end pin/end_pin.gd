extends Node2D

@onready var old_pos = position
var is_going = false

func _ready() -> void:
	$Area2D.area_entered.connect(trigger)

func trigger(_area):
	if not is_going:
		is_going = true
		$AudioStreamPlayer.play()
		var tween = create_tween()
		Level.is_transitioning = true
		tween.tween_property(self, "position", position+360*Vector2.UP, 3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
		Level.get_camera().shake = 2.4

		await tween.finished

		Level.is_transitioning = false
		Level.change_level()
