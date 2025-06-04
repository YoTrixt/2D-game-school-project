extends CharacterBody2D
class_name BatEnemy
#This is the second enemy type created 
#Flying enemy type swift yet week attacks accompanied with no HP at all

#General variables 
var Speed = 30.0 
var IsChasing: bool 
var MinHealth = 0.0
var Health = 15.0
var Dead: bool = false
var EnemyDamage = 5.0
var DealingDmg: bool = false
var CanReceiveDmg: bool = true
@onready var Potato = preload("res://Assets/Scenes/PotatoConsumable.tscn")
var Dir: Vector2

#Variables for the Player character
var Player: CharacterBody2D
var PlayerInArea = false

func _ready():
	#Loads the mastervolume on ready
	var linear = GameManager.MasterVolume / 100.0
	var db = -80.0 if linear == 0 else 20.0 * log(linear) / log(10)
	
	var AttackSound = $EnemyAttackingSound
	AttackSound.stream = preload("res://Assets/Sounds/slash-21834.mp3")
	AttackSound.volume_db = db + 15

func _process(delta):
	#Chasing mechanic + movement function call and global variables
	GameManager.BatDmg = EnemyDamage
	GameManager.BatAttackZone = $BatAttackArea
	
	if GameManager.PlayerAlive:
		IsChasing = true
	else:
		IsChasing = false
	
	move(delta)
	handle_animations()
	

func move(delta):
	#The movement function
	if !Dead:
		if !IsChasing:
			velocity += Dir * Speed * delta
		elif IsChasing:
			Player = GameManager.PlayerBody
			velocity = position.direction_to(Player.position) * Speed
			Dir.x = abs(velocity.x) / velocity.x
	elif Dead:
		velocity.x = 0.0
	
	move_and_slide()

func _on_direction_timer_timeout():
	#Timer for the random wandering
	$DirectionTimer.wait_time = choose([1.0, 1.5, 2.0])
	if !IsChasing:
		Dir = choose([Vector2.RIGHT, Vector2.UP, Vector2.LEFT, Vector2.DOWN])
		print(Dir)

func choose(array):
	#Randomizer function
	array.shuffle()
	return array.front()

func handle_animations():
	#Function for handling the animations according to the if statements
	var AnimSprite = $AnimatedSprite2D
	if !Dead and !DealingDmg:
		AnimSprite.play("Idle")
		if Dir.x == -1:
			AnimSprite.flip_h = false
		elif Dir.x == 1:
			AnimSprite.flip_h = true
	elif Dead:
		CanReceiveDmg = false
		AnimSprite.play("Die")
		await get_tree().create_timer(1).timeout
		handle_death()
	elif !Dead and DealingDmg:
		AnimSprite.play("Attack")

func handle_death():
	#Handles the death of the bat
	DyingSoundEffect.play()
	await get_tree().create_timer(1).timeout
	self.queue_free()

func _on_hitbox_area_entered(area):
	#Main combat function
	if area == GameManager.PlayerAttackZone and CanReceiveDmg:
		var Dmg = GameManager.PlayerDmg
		Health -= Dmg
		if Health <= MinHealth:
			Health = MinHealth
			Dead = true
			SpawnPotato()

func _on_bat_attack_area_area_entered(area):
	#Seconday combat function
	if area == GameManager.PlayerHitbox:
		DealingDmg = true
		$EnemyAttackingSound.play()
		await get_tree().create_timer(1.25).timeout
		DealingDmg = false

func SpawnPotato():
	#Spawn potato on death function
	var PotatoInstance = Potato.instantiate()
	PotatoInstance.global_position = $Marker2D.global_position
	await get_tree().create_timer(1).timeout
	get_parent().add_child(PotatoInstance)
