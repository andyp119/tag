extends Area2D

@onready var timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		timer.start()
		body.set_speed(150)
		await get_tree().create_timer(3).timeout
		body.set_speed(300)
