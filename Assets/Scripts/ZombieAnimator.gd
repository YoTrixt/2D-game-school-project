extends Node2D

@export var zombie_controller : ZombieController
@export var sprite : Sprite2D
@export var animation_player : AnimationPlayer

func _process(_delta):
	#flip the character
	if zombie_controller.Direction == 1:
		sprite.flip_h = false
	elif zombie_controller.Direction == -1:
		sprite.flip_h = true
