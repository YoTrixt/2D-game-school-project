extends CharacterBody2D
class_name PlayerController

@export var Health = 100.0
@export var PlayerSpeed = 7.5
@export var JumpPower = 10.0
@export var JumpLimit: float = 2.0
var JumpCount: float

var SpeedMultiplier = 30.0
var JumpMultiplier = -30.0
var Direction = 0

		
func _physics_process(delta: float) -> void:
	# Handle jump.
	if Input.is_action_just_pressed("Jump") and JumpCount > 1:
		velocity.y = JumpPower * JumpMultiplier
		JumpCount -= 1
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		JumpCount = JumpLimit
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	Direction = Input.get_axis("MoveLeft", "MoveRight")
	if Direction:
		velocity.x = Direction * PlayerSpeed * SpeedMultiplier
	else:
		velocity.x = move_toward(velocity.x, 0, PlayerSpeed * SpeedMultiplier)

	move_and_slide()
