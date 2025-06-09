extends CharacterBody2D
# The main boss of the game whom you gotta hunt down in order to win

# General variables
var CanGetHit: bool = true
var Health = 45
var MinHealth = 0
var Dead: bool = false
var IsRunning: bool = false
var Dir: Vector2
var ChickenSpeed = 50.0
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
		$AnimatedSprite2D.play("Walk")
		if !IsRunning:
			velocity += Dir * ChickenSpeed * delta
		elif IsRunning:
			var DirFromPlayer = GameManager.PlayerBody.position.direction_to(position) * ChickenSpeed * 3
			velocity.x = DirFromPlayer.x
			Dir.x = abs(velocity.x) / velocity.x
	
	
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
		start_running()
		if Health <= MinHealth:
			Health = MinHealth
			Dead = true
			handle_death()

func handle_death():
	# Handles the death of the boss
	GameManager.MatchWon = true
	CanGetHit = false
	$AnimatedSprite2D.play("Dead")
	velocity.x = 0.0
	await get_tree().create_timer(2).timeout
	get_tree().change_scene_to_file("res://Assets/Scenes/WinningScene.tscn")

func getting_hit_cooldown(wait_time):
	# Cooldown to not insta kill the enemy by spamming attack
	CanGetHit = false
	await get_tree().create_timer(wait_time).timeout
	CanGetHit = true

func start_running():
	# Starts running away from the player after being hit
	IsRunning = true
	print("The boss is running")
	await get_tree().create_timer(7.5).timeout
	IsRunning = false
	print("The boss is not running.")

func _on_direction_timer_timeout():
	# Timer for the randomized wandering
	$DirectionTimer.wait_time = choose([1.5,2,2.5])
	if !IsRunning:
		Dir = choose([Vector2.RIGHT, Vector2.LEFT])
		velocity.x = 0.0

func choose(array):
	# Randomizer function
	array.shuffle()
	return array.front()
