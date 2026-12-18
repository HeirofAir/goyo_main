extends Area2D


@export var ConnectedRoom: String

@export var PlayerPos: Vector2
@export var PlayerJumpOnEnter: bool = false

@export var new_variable: int

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		RoomChange.Activate = true
		RoomChange.new_variable = new_variable
		RoomChange.PlayerPos = PlayerPos
		RoomChange.PlayerJumpOnEnter = PlayerJumpOnEnter
		get_tree().call_deferred("change_scene_to_file", ConnectedRoom)
