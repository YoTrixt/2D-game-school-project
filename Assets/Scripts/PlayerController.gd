extends CharacterBody2D
class_name PlayerController

@export var Speed = 10.0
@export var JumpPower = 10.0

var SpeedMultiplier = 30.0
var JumpMultiplier = -30.0
var Direction = 0

#const SPEED = 300.0
#const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JumpPower * JumpMultiplier

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	Direction = Input.get_axis("MoveLeft", "MoveRight")
	if Direction:
		velocity.x = Direction * Speed * SpeedMultiplier
	else:
		velocity.x = move_toward(velocity.x, 0, Speed * SpeedMultiplier)

	move_and_slide()
