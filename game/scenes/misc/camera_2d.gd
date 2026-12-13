extends Camera2D

var shake = 0
var power = 15


@onready var noise := FastNoiseLite.new()

var noise_pos = 0

func _ready() -> void:
	noise.frequency = 8.0
	Level.restart.connect(restart)
	$AnimatedSprite2D.play("0")

func restart():
	$AnimatedSprite2D.play("0")

func _process(delta) -> void:
	if shake >= 0:
		noise_pos += delta*0.5
		offset.x = noise.get_noise_2d(-100, noise_pos)*power
		offset.y = noise.get_noise_2d(100, noise_pos)*power
		shake -= delta
	else:
		offset = lerp(offset, Vector2.ZERO, 0.9)
