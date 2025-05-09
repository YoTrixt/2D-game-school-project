extends Node

#GameManager.gd handles global variables and functions for easier access

#PlayerBody helps access the player character easier
var PlayerBody: CharacterBody2D
var PlayerDmg: int
var IsDealingDamage: bool
var AllowAttack: bool = true

var PotatoCounter = NinePatchRect
var PotatoCount = 0

var Character: Node2D
var Customization: Node2D

var save_path := "user://customization.cfg"

func load_customization_to(character):
	var config_file := ConfigFile.new()
	var error := config_file.load(save_path)

	if error != OK:
		print("Load customization error: ", error)
		return
	
	for part in ["Head", "Body", "Scarf", "Eyes", "Outline"]:
		var color: Color = config_file.get_value("Customization", part, Color.WHITE)
		character.set_color(part, color)

var CurrentLevel = 1
var LevelPath = "res://Assets/Scenes/Levels/"

func NextLevel():
	CurrentLevel += 1
	var FullPath = LevelPath + "Level " + str(CurrentLevel) + ".tscn"
	get_tree().change_scene_to_file(FullPath)
	print("Portal succeeded, you have traveled to Level " + str(CurrentLevel))
