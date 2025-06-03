extends CharacterBody2D
class_name MushroomEnemy

@export var MushroomSpeed = 30.0 
var IsChasing: bool = false

var MaxHealth = 70.0
var MinHealth = 0.0
var Health = 70.0

var Dead: bool = false
var ReceivingDmg: bool = false
var EnemyDamage = 15.0
var DealingDmg: bool = false

@onready var Potato = preload("res://Assets/Scenes/PotatoConsumable.tscn")

var Dir: Vector2
var KnockbackForce = -20.0
var IsWandering: bool = true
const gravity = 900.0
var CanGetHit: bool = true

var Player: CharacterBody2D
var PlayerInArea = false



func _ready():
	var linear = GameManager.MasterVolume / 100.0
	var db = -80.0 if linear == 0 else 20.0 * log(linear) / log(10)
	
	var AttackSound = $EnemyAttackingSound
	AttackSound.stream = preload("res://Assets/Sounds/hard-punch-90179.mp3")
	AttackSound.volume_db = db + 15

func _process(delta):
	if !is_on_floor():
		velocity.y += gravity * delta
		velocity.x = 0.0
	
	GameManager.ShroomDmg = EnemyDamage
	GameManager.ShroomAttackZone = $ShroomAttackArea
	Player = GameManager.PlayerBody
	
	move(delta)
	handle_animation()
	move_and_slide()

func move(delta):
	if !Dead:
		if !IsChasing:
			velocity += Dir * MushroomSpeed * delta
		elif IsChasing and !ReceivingDmg:
			var DirToPlayer = position.direction_to(Player.position) * MushroomSpeed
			velocity.x = DirToPlayer.x
			Dir.x = abs(velocity.x) / velocity.x
		elif ReceivingDmg:
			var KnockbackDir = position.direction_to(Player.position) * KnockbackForce
			velocity.x = KnockbackDir.x
		IsWandering = true
	elif Dead:
		velocity.x = 0.0

func handle_animation():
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
	elif Dead and IsWandering:
		IsWandering = false
		AnimatedSprite.play("Dying")
		await get_tree().create_timer(1.0).timeout
		handle_death()
	elif !Dead and DealingDmg:
		AnimatedSprite.play("Attack")

func handle_death():
	DyingSoundEffect.play()
	await get_tree().create_timer(1.125).timeout
	self.queue_free()
	#create loot drop

func _on_direction_timer_timeout():
	$DirectionTimer.wait_time = choose([1.5,2,2.5])
	if !IsChasing:
		Dir = choose([Vector2.RIGHT, Vector2.LEFT])
		velocity.x = 0.0

func choose(array):
	array.shuffle()
	return array.front()

func _on_hitbox_area_entered(area):
		if area == GameManager.PlayerAttackZone and CanGetHit:
			var Dmg = GameManager.PlayerDmg * GameManager.PlayerDmgMultiplier
			Health -= Dmg
			getting_hit_cooldown()
			ReceivingDmg = true
			start_chase()
			if Health <= MinHealth:
				Health = MinHealth
				Dead = true
				SpawnPotato()

func _on_shroom_attack_area_area_entered(area):
	if area == GameManager.PlayerHitbox:
		DealingDmg = true
		$EnemyAttackingSound.play()
		await get_tree().create_timer(1.25).timeout
		DealingDmg = false

func start_chase():
			IsChasing = true
			await get_tree().create_timer(5.0).timeout
			IsChasing = false

func getting_hit_cooldown():
	CanGetHit = false
	await get_tree().create_timer(1.0).timeout
	CanGetHit = true

func SpawnPotato():
		var PotatoInstance = Potato.instantiate()
		PotatoInstance.global_position = $Marker2D.global_position
		await get_tree().create_timer(1).timeout
		get_parent().add_child(PotatoInstance)
