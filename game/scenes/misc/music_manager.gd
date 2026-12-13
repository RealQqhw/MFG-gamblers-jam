extends AudioStreamPlayer2D

var tween: Tween

func cut_music():
	if tween and tween.is_running():
		tween.kill()

	tween = get_tree().create_tween()
	tween.tween_property(self, "volume_db", -40.0, 2.0)

func start_music(music):
	if tween and tween.is_running():
		tween.kill()

	stream = music
	volume_db = -40.0
	play()

	tween = get_tree().create_tween()
	tween.tween_property(self, "volume_db", 0.0, 0.5)
