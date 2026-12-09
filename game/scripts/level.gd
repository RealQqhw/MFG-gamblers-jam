extends Node

var level_index = 0

func fade(from: Color, to: Color, time = 1):
	var rect = ColorRect.new()
	var fade_layer = CanvasLayer.new()
	fade_layer.layer = 99
	fade_layer.add_child(rect)

	rect.color = from
	rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	get_node("/root").add_child(fade_layer)
	var tween = get_tree().create_tween()
	tween.tween_property(rect, "color", to, 1)
	await tween.finished
	rect.queue_free()

func next_level(level = null):

	await fade(Color(0,0,0,0), Color(0,0,0,1), 2)

	if level:
		get_tree().change_scene_to_file(level)
	else:
		level_index += 1
		get_tree().change_scene_to_file("res://scenes/levels/level_"+str(level_index)+".tscn")

	print("aa")
	await fade(Color(0,0,0,1), Color(0,0,0,0), 2)
	print("aa")

	return
