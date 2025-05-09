extends CharacterBody2D
#class_name PlayerController is being used by portal
class_name PlayerController

@export var PlayerSpeed = 3.75
@export var JumpPower = 10.0
@export var JumpLimit: float = 2.0
@export var PlayerDamage = 15
var JumpCount: float

var SpeedMultiplier = 30.0
var JumpMultiplier = -30.0
var direction = 0

func _ready():
	GameManager.PlayerBody = self
	GameManager.PlayerDmg = PlayerDamage

func _physics_process(delta):
	# Handle jump.
	if Input.is_action_just_pressed("Jump") and JumpCount > 1 and !GameManager.IsDealingDamage:
		velocity.y = JumpPower * JumpMultiplier
		JumpCount -= 1
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		JumpCount = JumpLimit
	
	# Movement
	if !GameManager.IsDealingDamage:
		direction = Input.get_axis("MoveLeft", "MoveRight")
		if direction:
			velocity.x = direction * PlayerSpeed * SpeedMultiplier
		else:
			velocity.x = move_toward(velocity.x, 0, PlayerSpeed * SpeedMultiplier)
	
	move_and_slide()
