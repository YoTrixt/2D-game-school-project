extends Node

var CurrentLevel = 1
var LevelPath = "res://Assets/Scenes/Levels/"


func next_level():
	CurrentLevel += 1
	var FullPath = LevelPath + "Level " + str(CurrentLevel) + ".tscn"
	get_tree().change_scene_to_file(FullPath)
	print("Portal succeeded, you have traveled to Level " + str(CurrentLevel))
