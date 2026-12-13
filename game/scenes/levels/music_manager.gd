extends AudioStreamPlayer2D

func cut_music():
	var tween = get_tree().create_tween()
	tween.tween_property(self, "volume_db", -80, 2)

	await tween.finished

	stream = null
