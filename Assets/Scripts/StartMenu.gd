extends Control 

func _on_play_pressed():
	ButtonSound.play()
	get_tree().change_scene_to_file("res://Assets/Scenes/Customization.tscn")


func _on_options_pressed():
	ButtonSound.play()
	get_tree().change_scene_to_file("res://Assets/Scenes/InformationTab.tscn")


func _on_exit_pressed():
	ButtonSound.play()
	get_tree().quit()
