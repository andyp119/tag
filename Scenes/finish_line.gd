extends Area2D
var win_scene: PackedScene = load("res://Scenes/win.tscn")
var level_scene: PackedScene = load("res://Level/level_1.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
func _process(float) -> void:
	if Input.is_action_just_pressed("reset"):
		get_tree().change_scene_to_packed(level_scene)
		print("RESET")


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		get_tree().change_scene_to_packed(win_scene)
