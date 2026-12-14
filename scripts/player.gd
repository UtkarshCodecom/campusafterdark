extends Sprite2D

## How fast the Keeper moves, in pixels per second. Change it in the Inspector.
@export var speed: float = 200.0


func _process(delta: float) -> void:
	# get_vector reads the four arrow-key actions and keeps the length at most 1,
	# so diagonal movement is not faster than straight movement.
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	position += direction * speed * delta
