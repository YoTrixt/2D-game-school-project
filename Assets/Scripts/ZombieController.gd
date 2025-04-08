extends Area2D
class_name ZombieController

@export var Health = 30
@export var ZombieSpeed = 10.0
@export var Dmg = 15.0

var SpeedMultiplier = 30.0

func _on_body_entered(body):
	if body is PlayerController:
		pass
