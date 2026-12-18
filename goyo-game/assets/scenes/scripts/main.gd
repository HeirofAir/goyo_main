extends Node2D

var score: int = 0
# Called when the node enters the scene tree for the first time.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var items = $area1.get_node_or_null("item")
	if items:
		for item in items.get_children():
			item.collected.connect(increase_score)



#scoreforDoor
func increase_score() -> void:
	score +=1
