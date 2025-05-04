extends Node2D

#@export var GameManager.PlayerBody : PlayerController
@export var animation_player : AnimationPlayer
@export var sprite : Sprite2D

@onready var Head: Sprite2D = $Head
@onready var Body: Sprite2D = $Body
@onready var Scarf: Sprite2D = $Scarf
@onready var Eyes: Sprite2D = $Eyes
@onready var Outline: Sprite2D = $Outline

var sprites: Array[Sprite2D]

func _ready():
	sprites = [Head, Body, Scarf, Eyes, Outline]

func _process(_delta):
	#flip the character
	var flip = GameManager.PlayerBody.direction != 1
	for sprite in sprites:
		if sprite != null:
			sprite.flip_h = flip

	#walking animation
	if abs(GameManager.PlayerBody.velocity.x) > 0.0:
		animation_player.play("Walk")
	else: 
		animation_player.play("Idle")
	#jumping animation
	if GameManager.PlayerBody.velocity.y < 0.0:
		animation_player.play("Jump")
	elif GameManager.PlayerBody.velocity.y > 0.0:
		animation_player.play("Fall")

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
