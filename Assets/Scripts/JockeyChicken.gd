extends CharacterBody2D

var CanGetHit: bool = true
var Health = 200
var MinHealth = 0
var Dead: bool = false
var ReceivingDmg: bool = false
var IsRunning: bool = false
var Dir: Vector2
var ChickenSpeed = 50.0
var KnockbackForce = -50
var Gravity = 900.0

func _process(delta):
	#Movement function call and global variables
	if !is_on_floor():
		velocity.y += Gravity * delta
		velocity.x = 0.0
	
	move(delta)
	move_and_slide()

func move(delta):
	#The movement functions that controls most of the enemy's behavior
	if !Dead:
		$AnimatedSprite2D.play("Idle")
		if !IsRunning:
			velocity += Dir * ChickenSpeed * delta
		elif IsRunning and !ReceivingDmg:
			var DirFromPlayer = GameManager.PlayerBody.position.direction_to(position) * ChickenSpeed
			velocity.x = DirFromPlayer.x
			Dir.x = abs(velocity.x) / velocity.x
		elif ReceivingDmg:
			var KnockbackDir = position.direction_to(GameManager.PlayerBody.position) * KnockbackForce
			velocity.x = KnockbackDir.x
	elif Dead:
		CanGetHit = false
		$AnimatedSprite2D.play("Dead")
		velocity.x = 0.0
	
	if Dir.x == -1:
		$AnimatedSprite2D.flip_h = false
	elif Dir.x == 1:
		$AnimatedSprite2D.flip_h = true

func _on_hitbox_area_entered(area):
	#Main combat function
	if area == GameManager.PlayerAttackZone and CanGetHit:
		var Dmg = GameManager.PlayerDmg
		Health -= Dmg
		getting_hit_cooldown(1.0)
		ReceivingDmg = true
		start_running()
		if Health <= MinHealth:
			Health = MinHealth
			Dead = true

func getting_hit_cooldown(wait_time):
	#Cooldown to not insta kill the enemy by spamming attack
	CanGetHit = false
	await get_tree().create_timer(wait_time).timeout
	CanGetHit = true

func start_running():
	IsRunning = true
	await get_tree().create_timer(7.5).timeout
	IsRunning = false


func _on_direction_timer_timeout():
	#Timer for the randomized wandering
	$DirectionTimer.wait_time = choose([1.5,2,2.5])
	if !IsRunning:
		Dir = choose([Vector2.RIGHT, Vector2.LEFT])
		velocity.x = 0.0

func choose(array):
	#Randomizer function
	array.shuffle()
	return array.front()
