extends Area2D

func _on_body_entered(body):
	if body is PlayerController:
		get_tree().change_scene_to_file("res://Assets/Scenes/UpgradeMenu.tscn")
