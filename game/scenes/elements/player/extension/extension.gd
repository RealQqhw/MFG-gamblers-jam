extends CollisionShape2D

@onready var particles = $CPUParticles2D

func _ready() -> void:
	particles.emitting = true

func remove():
	particles.emitting = true
	set_deferred("disabled", true)
	$Sprite2D.visible = false
	await particles.finished
	queue_free()
