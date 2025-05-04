extends Node

#GameManager.gd handles global variables and functions for easier access

#PlayerBody helps access the player character easier
var PlayerBody: CharacterBody2D
var PlayerDmg: int

var CurrentLevel = 1
var LevelPath = "res://Assets/Scenes/Levels/"

func NextLevel():
	CurrentLevel += 1
	var FullPath = LevelPath + "Level " + str(CurrentLevel) + ".tscn"
	get_tree().change_scene_to_file(FullPath)
	print("Portal succeeded, you have traveled to Level " + str(CurrentLevel))
