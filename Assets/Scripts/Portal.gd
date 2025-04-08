extends Area2D
class_name Portal

@export var Sprite : AnimatedSprite2D

var IsAvailable = false

func _ready():
	close()

#func open():

func close():
	IsAvailable = false

func _on_body_entered(body):
	if IsAvailable and body is PlayerController:
		GameManager.next_level()
