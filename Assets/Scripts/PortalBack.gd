extends Area2D
class_name PortalBack
#Self explanatory, teleports the player to the previous scene

func _on_body_entered(body):
	if body is PlayerController:
		GameManager.previous_level()
