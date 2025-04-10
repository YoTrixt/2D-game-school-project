extends CharacterBody2D

class_name MushroomEnemy

@export var MushroomSpeed = 30.0 
var IsChasing: bool = false

var MaxHealth = 70.0
var MinHealth = 0.0
var Health = 70.0

var Dead: bool = false
var ReceivingDmg: bool = false
var Dmg = 15.0
var DealingDmg: bool = false

var Dir: Vector2
var KnockbackForce = 200.0
var IsWandering: bool = true
const gravity = 900.0


func _process(delta):
	if !is_on_floor():
		velocity.y += gravity * delta
		velocity.x = 0.0
	move(delta)
	handle_animation()
	move_and_slide()

func move(delta):
	if !Dead:
		if !IsChasing:
			velocity += Dir * MushroomSpeed * delta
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

func handle_death():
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
