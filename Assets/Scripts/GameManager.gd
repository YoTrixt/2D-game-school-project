extends Node

#GameManager.gd handles global variables and functions for easier access

#PlayerBody helps access the player character easier
var PlayerBody: CharacterBody2D
var PlayerAlive: bool = true
var PlayerHP: int = 100
var HealthCounter = NinePatchRect
var PlayerDmg: float = 15.0
var PlayerSpeed: float = 3.75
var PlayerJump: float = 10.0
var IsDealingDamage: bool = false
var AllowAttack: bool = true
var PlayerHitbox: Area2D
var GettingHit: bool = false
var PlayerAttackZone = Area2D

var ShroomAttackZone: Area2D
var ShroomDmg: float

var BatAttackZone: Area2D
var BatDmg: float

var PotatoCounter = NinePatchRect
var PotatoCount = 30
var AllowDrop: bool = true
var PlantStates := {}

var Character: Node2D
var Customization: Node2D

var StopWatch: Panel
var EndGame: bool = false
var DeathSceneStarted: bool = false

var MasterVolume: int = 100
var save_path := "user://customization.cfg"

func _ready():
	TimeCounter.visible = false
	Potato_Counter.visible = false
	Health_Counter.visible = false


func _process(_float):
	if Input.is_action_just_pressed("Quit"):
		get_tree().quit()
	if Input.is_action_just_pressed("Info"):
		print("Current Level: ", CurrentLevel)
		print("Current HP: ", PlayerHP)

func load_customization_to(character):
	var config_file := ConfigFile.new()
	var error := config_file.load(save_path)

	if error != OK:
		print("Load customization error: ", error)
		return
	
	for part in ["Head", "Body", "Scarf", "Eyes", "Outline"]:
		var color: Color = config_file.get_value("Customization", part, Color.WHITE)
		character.set_color(part, color)

var CurrentLevel = 0
var LevelPath = "res://Assets/Scenes/Levels/"

func next_level():
	CurrentLevel += 1
	var FullPath = LevelPath + "Level " + str(CurrentLevel) + ".tscn"
	get_tree().change_scene_to_file(FullPath)
	print("Portal succeeded, you have traveled to Level " + str(CurrentLevel))

func previous_level():
	CurrentLevel -= 1
	var FullPath = LevelPath + "Level " + str(CurrentLevel) + ".tscn"
	get_tree().change_scene_to_file(FullPath)
	print("Portal succeeded, you have traveled to Level " + str(CurrentLevel))
