extends Area2D
# Scene that helps the player access the upgrading menu

func _on_body_entered(body):
	# Changes the scene to the upgrade menu on Player Character body enter
	if body is PlayerController:
		get_tree().change_scene_to_file("res://Assets/Scenes/UpgradeMenu.tscn")
