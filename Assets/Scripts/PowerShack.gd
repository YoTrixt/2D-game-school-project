extends Area2D
#Scene that helps the player access the upgrading menu

func _on_body_entered(body):
	if body is PlayerController:
		get_tree().change_scene_to_file("res://Assets/Scenes/UpgradeMenu.tscn")
