extends CharacterBody2D
#class_name PlayerController is being used by portal
class_name PlayerController

@export var PlayerSpeed = 3.75
@export var JumpPower = 10.0
@export var JumpLimit: float = 2.0
@export var PlayerDamage = 15.0
var JumpCount: float

var SpeedMultiplier = 30.0
var JumpMultiplier = -30.0
var direction = 0

@onready var AttackZoneCollision = $AttackZone/CollisionShape2D

func _ready():
	GameManager.PlayerBody = self
	GameManager.PlayerDmg = PlayerDamage
	GameManager.PlayerAttackZone = $AttackZone
	AttackZoneCollision.disabled = true

func _process(_dealt):
	if Input.is_action_just_pressed("Attack") and is_on_floor() and GameManager.AllowAttack:
		toggle_attack_collision()

func toggle_attack_collision():
	AttackZoneCollision.disabled = false
	await get_tree().create_timer(0.4).timeout
	AttackZoneCollision.disabled = true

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
