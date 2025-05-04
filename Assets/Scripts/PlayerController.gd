extends CharacterBody2D
class_name PlayerController

@onready var AttackZone = $AttackZone

@export var Health = 100.0
@export var PlayerSpeed = 7.5
@export var JumpPower = 10.0
@export var JumpLimit: float = 2.0
@export var PlayerDamage = 15
var JumpCount: float

var SpeedMultiplier = 30.0
var JumpMultiplier = -30.0
var direction = 0

var AttackType: String
var CurrentAttack: bool

func _ready():
	GameManager.PlayerBody = self
	CurrentAttack = false
	GameManager.PlayerDmg = PlayerDamage

func _physics_process(delta):
	# Handle jump.
	if Input.is_action_just_pressed("Jump") and JumpCount > 1:
		velocity.y = JumpPower * JumpMultiplier
		JumpCount -= 1
	
	if !CurrentAttack:
		if Input.is_action_just_pressed("LMB") or Input.is_action_just_pressed("RMB"):
			CurrentAttack = true
			if Input.is_action_just_pressed("LMB") and is_on_floor():
				AttackType = "Weak"
			elif Input.is_action_just_pressed("RMB") and is_on_floor():
				AttackType = "Strong"
#			handle_attack_animation(AttackType)
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		JumpCount = JumpLimit
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	direction = Input.get_axis("MoveLeft", "MoveRight")
	if direction:
		velocity.x = direction * PlayerSpeed * SpeedMultiplier
	else:
		velocity.x = move_toward(velocity.x, 0, PlayerSpeed * SpeedMultiplier)

	move_and_slide()
