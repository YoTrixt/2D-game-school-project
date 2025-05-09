extends Node2D

#@export var GameManager.PlayerBody : PlayerController
@export var animation_player : AnimationPlayer

var IsDealingDamage: bool = false
@onready var AttackZone: Area2D = get_parent().get_node("AttackZone")

@onready var Head: Sprite2D = $Head
@onready var Body: Sprite2D = $Body
@onready var Scarf: Sprite2D = $Scarf
@onready var Eyes: Sprite2D = $Eyes
@onready var Outline: Sprite2D = $Outline

var sprites: Array[Sprite2D]

func _ready():
	sprites = [Head, Body, Scarf, Eyes, Outline]
	GameManager.Character = self
	GameManager.IsDealingDamage = IsDealingDamage

var last_direction := 1  # 1 = right, -1 = left

func _process(_delta):
	var direction = GameManager.PlayerBody.direction
	
	# Update last_direction only when moving
	if direction != 0:
		last_direction = direction
	
	var flip = last_direction == -1
	for sprite in sprites:
		if sprite != null:
			sprite.flip_h = flip
			AttackZone.scale.x = -1.0 if flip else 1.0
			
	if !IsDealingDamage:
		if abs(GameManager.PlayerBody.velocity.x) >0.0:
			animation_player.play("Walk")
		else:
			animation_player.play("Idle")
		
		if GameManager.PlayerBody.velocity.y < 0.0:
			animation_player.play("Jump")
		elif GameManager.PlayerBody.velocity.y > 0.0:
			animation_player.play("Fall")
	
	if Input.is_action_just_pressed("Attack") and GameManager.PlayerBody.is_on_floor() and GameManager.AllowAttack:
		animation_player.play("Attack")
		IsDealingDamage = true
		GameManager.PlayerBody.set_physics_process(false)
		$AttackCooldown.start()

func set_color(color_name, color):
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
	IsDealingDamage = false
	GameManager.PlayerBody.set_physics_process(true)
