extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("is_on_ladder"):
		body.is_on_ladder(true)
		
func _on_body_exited(body: Node2D) -> void:
	if body.has_method("is_on_ladder"):
		body.is_on_ladder(false)
