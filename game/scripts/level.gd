extends Node

var level_index = 0
var is_transitioning = false

signal restart
signal reset_extensions

func fade(from: Color, to: Color, time := 1.0):
	var rect = ColorRect.new()
	var fade_layer = CanvasLayer.new()
	fade_layer.layer = 99
	fade_layer.add_child(rect)

	rect.color = from
	rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	get_node("/root").add_child(fade_layer)
	var tween = get_tree().create_tween()
	tween.tween_property(rect, "color", to, time)
	await tween.finished
	rect.queue_free()

func change_level(level = null):

	if not is_transitioning:
		is_transitioning = true

		await fade(Color(0,0,0,0), Color(0,0,0,1), 2)

		if level:
			get_tree().change_scene_to_file(level)
		else:
			level_index += 1
			if level_index == 1:
				MusicManager.start_music(load("res://assets/sounds/music/lock and key full.mp3"))
			print(level_index)

			get_tree().change_scene_to_file("res://scenes/levels/level_"+str(level_index)+".tscn")

		await fade(Color(0,0,0,1), Color(0,0,0,0), 2)

		is_transitioning = false

		return

func restart_level():
	if not is_transitioning:
		is_transitioning = true

		await fade(Color(0,0,0,0), Color(0,0,0,1), 0.3)

		restart.emit()

		await fade(Color(0,0,0,1), Color(0,0,0,0), 0.3)

		is_transitioning = false

func get_camera():
	return get_tree().get_first_node_in_group("Camera")

func get_tilemap():
	return get_tree().get_first_node_in_group("LevelTileMap")
