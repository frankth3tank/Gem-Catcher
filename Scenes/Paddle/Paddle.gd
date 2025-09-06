extends Area2D

class_name Paddle

const SPEED: float = 360.0
const MARGIN: float = 55.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	# if Input.is_action_pressed("move_left"):
	# 	position.x -= SPEED * delta

	# if Input.is_action_pressed("move_right"):
	# 	position.x += SPEED * delta

	var movement: float = Input.get_axis("move_left", "move_right")

	position.x += SPEED * delta * movement

	position.x = clampf(
		position.x, 
		Game.get_vpr().position.x + MARGIN, 
		Game.get_vpr().end.x - MARGIN
	)


func _on_area_entered(_area: Area2D) -> void:
	print("Something collided with the paddle")
