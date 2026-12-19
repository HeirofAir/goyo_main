extends Area2D

signal collected

var _collected := false

func _enter_tree() -> void:
	add_to_group("items")

func _on_body_entered(body: Node2D) -> void:
	if _collected or not body.is_in_group("player"):
		return
	_collected = true
	collected.emit()
	queue_free()
