extends Node2D
#This script is for appearance and animation of the character
#This helps to create a clear boundary between appearance code and actual code in PlayerController.gd

#General variables
@export var animation_player : AnimationPlayer
@onready var AttackZone: Area2D = get_parent().get_node("AttackZone")
@onready var Head: Sprite2D = $Head
@onready var Body: Sprite2D = $Body
@onready var Scarf: Sprite2D = $Scarf
@onready var Eyes: Sprite2D = $Eyes
@onready var Outline: Sprite2D = $Outline
@onready var Extra: Sprite2D = $Extra
var sprites: Array[Sprite2D]
var last_direction := 1  # 1 = right, -1 = left

func _ready():
	#Ready function for the customization
	sprites = [Head, Body, Scarf, Eyes, Outline, Extra]
	GameManager.Character = self

func _process(_delta):
	#Handles animations and character movement appearance such as direction
	if !GameManager.PlayerAlive and !GameManager.DeathSceneStarted:
		animation_player.play("Dead")
		DyingSoundEffect.play()
		var tree = get_tree()
		await get_tree().create_timer(1.2).timeout
		tree.change_scene_to_file("res://Assets/Scenes/DeathScene.tscn")
	
	var direction = GameManager.PlayerBody.direction
		
	if direction != 0:
		last_direction = direction
		
	var flip = last_direction == -1
	for sprite in sprites:
		if sprite != null:
			sprite.flip_h = flip
		AttackZone.scale.x = -1.0 if flip else 1.0
		
	if !GameManager.IsDealingDamage and !GameManager.GettingHit:
		if abs(GameManager.PlayerBody.velocity.x) > 0.0:
			animation_player.play("Walk")
		else:
			animation_player.play("Idle")
		
		if GameManager.PlayerBody.velocity.y < 0.0:
			animation_player.play("Jump")
		elif GameManager.PlayerBody.velocity.y > 0.0:
			animation_player.play("Fall")
	
	if GameManager.GettingHit:
		await get_tree().create_timer(0.5).timeout
		animation_player.play("Hit")
	
	if Input.is_action_just_pressed("Attack") and GameManager.PlayerBody.is_on_floor() and GameManager.AllowAttack:
		animation_player.play("Attack")
		GameManager.IsDealingDamage = true
		GameManager.PlayerBody.set_physics_process(false)
		$AttackCooldown.start()


func set_color(color_name, color):
	#Function for the customization
	match color_name:
		"Head": 
			$Head.self_modulate = color
		"Body":
			$Body.self_modulate = color
		"Scarf":
			$Scarf.self_modulate = color
		"Eyes":
			$Eyes.self_modulate = color
		"Outline":
			$Outline.self_modulate = color


func _on_attack_cooldown_timeout():
	#Returns the physics to the player after the attack is done
	GameManager.IsDealingDamage = false
	GameManager.PlayerBody.set_physics_process(true)
