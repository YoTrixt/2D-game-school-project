extends CharacterBody2D
class_name MushroomEnemy
# First enemy type created
# Ground enemy with slow but heavy attacks accompanied by a lot of HP

# General variables used in the functions 
var MushroomSpeed = 30.0 
var IsChasing: bool = false
var MinHealth = 0.0
var Health = 70.0
var Dead: bool = false
var ReceivingDmg: bool = false
var EnemyDamage = 15.0
var DealingDmg: bool = false
@onready var Potato = preload("res://Assets/Scenes/PotatoConsumable.tscn")
var Dir: Vector2
var KnockbackForce = -20.0
const Gravity = 900.0
var CanGetHit: bool = true
var Dropping: int

# Variables for the Player character
var PlayerInArea = false

func _ready():
	# Loads the sound settings
	var linear = GameManager.MasterVolume / 100.0
	var db = -80.0 if linear == 0 else 20.0 * log(linear) / log(10)
	
	var AttackSound = $EnemyAttackingSound
	AttackSound.stream = preload("res://Assets/Sounds/hard-punch-90179.mp3")
	AttackSound.volume_db = db + 15

func _process(delta):
	# Movement function call and global variables
	if !is_on_floor():
		velocity.y += Gravity * delta
		velocity.x = 0.0
	
	if GameManager.MatchWon:
		await get_tree().create_timer(0.5).timeout
		queue_free()
	
	GameManager.ShroomDmg = EnemyDamage
	GameManager.ShroomAttackZone = $ShroomAttackArea
	
	move(delta)
	handle_animation()
	move_and_slide()

func move(delta):
	# The movement functions that controls most of the enemy's behavior
	if !Dead:
		if !IsChasing:
			velocity += Dir * MushroomSpeed * delta
		elif IsChasing and !ReceivingDmg:
			var DirToPlayer = position.direction_to(GameManager.PlayerBody.position) * MushroomSpeed
			velocity.x = DirToPlayer.x
			Dir.x = abs(velocity.x) / velocity.x
		elif ReceivingDmg:
			var KnockbackDir = position.direction_to(GameManager.PlayerBody.position) * KnockbackForce
			velocity.x = KnockbackDir.x
	else:
		velocity.x = 0.0

func handle_animation():
	# Function that handles the animation
	var AnimatedSprite = $AnimatedSprite2D
	if !Dead and !ReceivingDmg and !DealingDmg:
		AnimatedSprite.play("Moving")
		if Dir.x == -1:
			AnimatedSprite.flip_h = false
		elif Dir.x == 1:
			AnimatedSprite.flip_h = true
	elif !Dead and ReceivingDmg and !DealingDmg:
		AnimatedSprite.play("ReceivingDmg")
		await get_tree().create_timer(0.625).timeout
		ReceivingDmg = false
	elif Dead:
		AnimatedSprite.play("Dying")
		await get_tree().create_timer(1.0).timeout
		handle_death()
	elif !Dead and DealingDmg:
		AnimatedSprite.play("Attack")

func handle_death():
	# Handles the death of the enemy
	DyingSoundEffect.play()
	await get_tree().create_timer(1.125).timeout
	self.queue_free()

func _on_direction_timer_timeout():
	# Timer for the randomized wandering
	$DirectionTimer.wait_time = choose([1.5,2,2.5])
	if !IsChasing:
		Dir = choose([Vector2.RIGHT, Vector2.LEFT])
		velocity.x = 0.0

func choose(array):
	# Randomizer function
	array.shuffle()
	return array.front()

func _on_hitbox_area_entered(area):
	# Main combat function
	if area == GameManager.PlayerAttackZone and CanGetHit:
		var Dmg = GameManager.PlayerDmg
		Health -= Dmg
		getting_hit_cooldown(1.0)
		ReceivingDmg = true
		start_chase()
		if Health <= MinHealth:
			Health = MinHealth
			Dead = true
			Dropping = choose([1, 2])
			SpawnPotato()

func _on_shroom_attack_area_area_entered(area):
	# Secondary combat function
	if area == GameManager.PlayerHitbox:
		DealingDmg = true
		$EnemyAttackingSound.play()
		await get_tree().create_timer(1.25).timeout
		DealingDmg = false

func start_chase():
	# Chasing mechanic
	IsChasing = true
	await get_tree().create_timer(5.0).timeout
	IsChasing = false

func getting_hit_cooldown(wait_time):
	# Cooldown to not insta kill the enemy by spamming attack
	CanGetHit = false
	await get_tree().create_timer(wait_time).timeout
	CanGetHit = true

func SpawnPotato():
	# Spawns a potato upon the death of the enemy.
	if Dropping == 2:
		var PotatoInstance = Potato.instantiate()
		PotatoInstance.global_position = $Marker2D.global_position
		await get_tree().create_timer(1).timeout
		get_parent().add_child(PotatoInstance)
	else:
		pass
