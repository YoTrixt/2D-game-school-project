extends Control 

func _on_play_pressed():
	get_tree().change_scene_to_file("res://Assets/Scenes/Customization.tscn")


func _on_options_pressed():
	get_tree().change_scene_to_file("res://Assets/Scenes/InformationTab.tscn")


func _on_exit_pressed():
	get_tree().quit()
