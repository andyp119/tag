extends CharacterBody2D

var SPEED = 300.0
const JUMP_VELOCITY = -400.0
const CLIMB_SPEED = 200.0
var on_ladder := false
var is_climbing := false

var player: PackedScene = load("res://Scenes/player_1.tscn")

func _ready() -> void:
	position = Vector2(35, 500)
	add_to_group("player")
	
func _physics_process(delta: float) -> void:
	var vertical_dir := Input.get_axis("up", "down")
	if on_ladder and vertical_dir != 0:
		is_climbing = true
	if not on_ladder:
		is_climbing = false
	if not is_on_floor() and not is_climbing:
		velocity += get_gravity() * delta
	elif is_climbing:
		velocity.y = vertical_dir * CLIMB_SPEED
	if Input.is_action_just_pressed("ui_accept") and (is_on_floor() or is_climbing):
		velocity.y = JUMP_VELOCITY
		is_climbing = false
		
	var horizontal_dir := Input.get_axis("right", "left")
	if horizontal_dir:
		velocity.x = horizontal_dir * SPEED
	else:
		velocity.x = 0
	wall_hop()
	move_and_slide()
	
func is_on_ladder(value: bool) -> void:
	on_ladder = value
	if not value:
		is_climbing = false
		
func teleport(target_position: Vector2) -> void:
	global_position = target_position
	velocity = Vector2.ZERO 
	
func set_speed(spd: int):
	SPEED = spd

func wall_hop():
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		if collider is StaticBody2D:
			if velocity.y != 0:
				if Input.is_action_just_pressed("ui_accept"):
					velocity.y = JUMP_VELOCITY
	
