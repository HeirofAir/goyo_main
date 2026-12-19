extends Node2D

var score: int = 0

func _ready() -> void:
	for item in get_tree().get_nodes_in_group("items"):
		item.collected.connect(increase_score)

#scoreforDoor
func increase_score() -> void:
	score += 1
