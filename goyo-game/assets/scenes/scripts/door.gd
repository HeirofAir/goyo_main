extends StaticBody2D
@onready var door: StaticBody2D = $"."

@export var open_distance:= 50
@export var open_speed:= 200

var is_open:= false
var start_position: Vector2

func _ready() -> void:
	if door:
		door.start_position = position
	else:
		pass
	
func open_door():
	if is_open:
		return
	is_open = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	if is_open:
		position.y = move_toward(
			position.y,
			start_position.y - open_distance,
			open_speed * delta
		)
func _on_button_area_entered(area:Area2D) -> void:
	open_door()
