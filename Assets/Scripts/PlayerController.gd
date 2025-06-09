extends CharacterBody2D
class_name PlayerController
# The main script for the Player Character's movement and actions

# General variables
@onready var Health = GameManager.PlayerHP
var MinHealth = 0
var CanReceiveDmg: bool = true
var Dead: bool = false
@onready var PlayerDamage = GameManager.PlayerDmg
@onready var AttackZoneCollision = $AttackZone/CollisionShape2D
@onready var PlayerSpeed = GameManager.PlayerSpeed
var SpeedMultiplier = 30.0
@onready var JumpPower = GameManager.PlayerJump
var JumpLimit = 2
var JumpCount: float
var JumpMultiplier = -30.0
var direction = 0

func _ready():
	# Onready properties
	$PowerUpTitle.position = $PowerUpMarker.position
	$PowerUpTitle.visible = false
	$Camera2D.enabled = false
	set_physics_process(false)
	
	# Combat variables
	GameManager.PlayerBody = self
	GameManager.PlayerAttackZone = $AttackZone
	AttackZoneCollision.disabled = true
	
	# Loads the mastervolume
	var linear = GameManager.MasterVolume / 100.0
	var db = -80.0 if linear == 0 else 20.0 * log(linear) / log(10)
	
	var AttackSound = $AttackingSound
	AttackSound.stream = preload("res://Assets/Sounds/punch-2-37333.mp3")
	AttackSound.volume_db = db + 25

func _process(_delta):
	# Combat 
	if !Dead:
		if Input.is_action_just_pressed("Attack") and is_on_floor() and GameManager.AllowAttack:
			$AttackingSound.play()
			toggle_attack_collision()
	
	# Debug info
	if Input.is_action_just_pressed("Info"):
		print("Player damage: ", PlayerDamage)
		print("Player speed: ", PlayerSpeed)
		print("Player jump power: ", JumpPower)
	
	# Show power-up message if needed
	if GameManager.PowerUpGotten:
		GameManager.PowerUpGotten = false
		$PowerUpTitle.visible = true
		$PowerUpTitle.text = GameManager.PowerUpGottenTxt
		await get_tree().create_timer(3.0).timeout
		$PowerUpTitle.visible = false

func toggle_attack_collision():
	# Turns on/off the collision shape for combat purposes
	AttackZoneCollision.disabled = false
	await get_tree().create_timer(1).timeout
	AttackZoneCollision.disabled = true

func _physics_process(delta):
	# Global Hitbox
	GameManager.PlayerHitbox = $Hitbox
	
	# General physics and movement
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		JumpCount = JumpLimit
	
	if !Dead:
		if Input.is_action_just_pressed("Jump") and JumpCount > 0 and !GameManager.IsDealingDamage:
			velocity.y = JumpPower * JumpMultiplier
			JumpCount -= 1
		
		if !GameManager.IsDealingDamage:
			direction = Input.get_axis("MoveLeft", "MoveRight")
			if direction:
				velocity.x = direction * PlayerSpeed * SpeedMultiplier
			else:
				velocity.x = move_toward(velocity.x, 0, PlayerSpeed * SpeedMultiplier)
		
		check_hitbox()
		move_and_slide()

func check_hitbox():
	# Checks hitbox in order to take damage
	var HitboxAreas = $Hitbox.get_overlapping_areas()
	var Damage: float = 0
	if HitboxAreas:
		var Hitbox = HitboxAreas.front()
		if Hitbox.get_parent() is MushroomEnemy:
			Damage = GameManager.ShroomDmg
		elif Hitbox.get_parent() is BatEnemy:
			Damage = GameManager.BatDmg
	
	# Checks if the damage cooldown is over
	if CanReceiveDmg:
		take_damage(Damage)

func take_damage(Damage):
	# The function to take damage
	if Damage != 0:
		if Health > 0:
			Health -= Damage
			GameManager.PlayerHP = Health
			if Health <= MinHealth:
				Health = 0
				Dead = true
				GameManager.PlayerAlive = false
			
			take_damage_cooldown(1.0)
			GameManager.GettingHit = true
			await get_tree().create_timer(0.8).timeout
			GameManager.GettingHit = false

func take_damage_cooldown(WaitTime):
	# Creates a cooldown in order to not insta die
	CanReceiveDmg = false
	await get_tree().create_timer(WaitTime).timeout
	CanReceiveDmg = true

func refresh_stats():
	# Refreshes stats from the upgrade menu
	PlayerDamage = GameManager.PlayerDmg
	PlayerSpeed = GameManager.PlayerSpeed
	JumpPower = GameManager.PlayerJump
