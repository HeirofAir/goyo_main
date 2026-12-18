extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $animations/AnimatedSprite2D



const SPEED = 100.0
const JUMP_VELOCITY = -250.0

func _ready() -> void:
	add_to_group("player")
	if RoomChange.Activate:
		set_deferred("global_position", RoomChange.PlayerPos)
		RoomChange.new_variable
		if RoomChange.PlayerJumpOnEnter:
			velocity.y = JUMP_VELOCITY
		RoomChange.Activate = false


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		animated_sprite_2d.play("jump")
		velocity.y = JUMP_VELOCITY
	elif (not is_on_floor() and animated_sprite_2d.animation != "jump"):
		animated_sprite_2d.play("midair")
	elif (velocity.x > 1 or velocity.x < -1) and is_on_floor():
		animated_sprite_2d.animation = "walk"
		animated_sprite_2d.play("walk")
	elif velocity.x == 0:
		animated_sprite_2d.animation = "idle"
		animated_sprite_2d.play("idle")
		

		
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	
	move_and_slide()
	
	if direction == 1.0:
		animated_sprite_2d.flip_h = false
	elif direction == -1.0:
		animated_sprite_2d.flip_h = true
