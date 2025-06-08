extends Node
#GameManager.gd handles global variables and functions for easier access between scenes

#PlayerBody helps access the player character easier
#Player related variables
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

#Mushroom enemy global variables
var ShroomAttackZone: Area2D
var ShroomDmg: float

#Bat enemy global variables
var BatAttackZone: Area2D
var BatDmg: float

#Global variables related to the potatoes
var PotatoCounter = NinePatchRect
var PotatoCount = 0
var AllowDrop: bool = true
var PlantStates := {}

#Global varialbes related to the power ups
var PowerUpGotten: bool = false
var PowerUpGottenTxt: String
var ScrollStates := {}

#Variables for the character customization
var Character: Node2D
var Customization: Node2D

#End game variables
var StopWatch: Panel
var EndGame: bool = false
var MatchWon: bool = false
var save_path := "user://customization.cfg"

#Volume
var MasterVolume: int = 100

func _ready():
	#Hides unnecessary scenes that autoload
	TimeCounter.visible = false
	Potato_Counter.visible = false
	Health_Counter.visible = false


func _process(_float):
	#Functions for easier debugging etc.
	if Input.is_action_just_pressed("Quit"):
		get_tree().quit()
	if Input.is_action_just_pressed("Info"):
		print("Current Level: ", CurrentLevel)
		print("Current HP: ", PlayerHP)
		print("Current Dmg: ", PlayerDmg)
		print("Current Speed: ", PlayerSpeed)
		print("Current Jump: ", PlayerJump)

func load_customization_to(character):
	#Function to load the character customizations
	var config_file := ConfigFile.new()
	var error := config_file.load(save_path)

	if error != OK:
		print("Load customization error: ", error)
		return
	
	for part in ["Head", "Body", "Scarf", "Eyes", "Outline"]:
		var color: Color = config_file.get_value("Customization", part, Color.WHITE)
		character.set_color(part, color)

#Variables for the portals
var CurrentLevel = 0
var LevelPath = "res://Assets/Scenes/Levels/"

func next_level():
	#Function to change to the next level
	CurrentLevel += 1
	var FullPath = LevelPath + "Level " + str(CurrentLevel) + ".tscn"
	get_tree().change_scene_to_file(FullPath)
	print("Portal succeeded, you have traveled to Level " + str(CurrentLevel))

func previous_level():
	#Function to change to the previous level
	CurrentLevel -= 1
	var FullPath = LevelPath + "Level " + str(CurrentLevel) + ".tscn"
	get_tree().change_scene_to_file(FullPath)
	print("Portal succeeded, you have traveled to Level " + str(CurrentLevel))
