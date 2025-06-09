extends Control 
# The starting menu code with its three buttons

func _on_play_pressed():
	# Starts the game
	ButtonSound.play()
	get_tree().change_scene_to_file("res://Assets/Scenes/Customization.tscn")

func _on_options_pressed():
	# Opens the information scene
	ButtonSound.play()
	get_tree().change_scene_to_file("res://Assets/Scenes/InformationTab.tscn")

func _on_exit_pressed():
	# Quits the game
	ButtonSound.play()
	get_tree().quit()
