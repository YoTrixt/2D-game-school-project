extends Area2D
class_name PortalBack

@export var Sprite : AnimatedSprite2D

func _on_body_entered(body):
	if body is PlayerController:
		GameManager.previous_level()
