extends StaticBody2D

@export var open_distance := 50
@export var open_speed := 200

var is_open := false
var start_position: Vector2
var remaining_items := 0

func _ready() -> void:
	start_position = position
	var items := get_tree().get_nodes_in_group("items")
	remaining_items = items.size()
	for item in items:
		item.collected.connect(_on_item_collected)
	if remaining_items == 0:
		open_door()

func _on_item_collected() -> void:
	remaining_items -= 1
	if remaining_items <= 0:
		open_door()

func open_door() -> void:
	if is_open:
		return
	is_open = true

func _process(delta: float) -> void:
	if is_open:
		position.y = move_toward(
			position.y,
			start_position.y - open_distance,
			open_speed * delta
		)
