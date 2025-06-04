extends Node2D
class_name UpgradingMenu
#Upgrading menu to add some more customization to the character and a different goal for the players

#Variables for faster access to the label nodes
@onready var HealthTxt = $ColorRect/HBoxContainer/Info/Health/HealthUpgradeI
@onready var StrengthTxt = $ColorRect/HBoxContainer/Info/Strength/StrengthUpgradeI
@onready var SpeedTxt = $ColorRect/HBoxContainer/Info/Speed/SpeedUpgradeI
@onready var JumpTxt = $ColorRect/HBoxContainer/Info/Jump/JumpUpgradeI

func _ready():
	#To make sure it shows the correct values the first time
	HealthTxt.text = str(GameManager.PlayerHP, " => ", (GameManager.PlayerHP + 10))
	StrengthTxt.text = str(GameManager.PlayerDmg, " => ", (GameManager.PlayerDmg + 2.5))
	SpeedTxt.text = str(GameManager.PlayerSpeed, " => ", (GameManager.PlayerSpeed + 0.75))
	JumpTxt.text = str(GameManager.PlayerJump, " => ", (GameManager.PlayerJump + 3))


func _on_health_upgrade_b_pressed():
	#Health upgrade
	if GameManager.PotatoCount >= 3:
		GameManager.PotatoCount -= 3
		GameManager.PlayerHP += 10
		HealthTxt.text = str(GameManager.PlayerHP, " => ", (GameManager.PlayerHP + 10))
		StrengthTxt.text = str(GameManager.PlayerDmg, " => ", (GameManager.PlayerDmg + 2.5))
		SpeedTxt.text = str(GameManager.PlayerSpeed, " => ", (GameManager.PlayerSpeed + 0.75))
		JumpTxt.text = str(GameManager.PlayerJump, " => ", (GameManager.PlayerJump + 3))


func _on_strength_upgrade_b_pressed():
	#Strength upgrade
	if GameManager.PotatoCount >= 3:
		GameManager.PotatoCount -= 3
		GameManager.PlayerDmg += 2.5
		HealthTxt.text = str(GameManager.PlayerHP, " => ", (GameManager.PlayerHP + 10))
		StrengthTxt.text = str(GameManager.PlayerDmg, " => ", (GameManager.PlayerDmg + 2.5))
		SpeedTxt.text = str(GameManager.PlayerSpeed, " => ", (GameManager.PlayerSpeed + 0.75))
		JumpTxt.text = str(GameManager.PlayerJump, " => ", (GameManager.PlayerJump + 3))


func _on_speed_upgrade_b_pressed():
	#Speed upgrade
	if GameManager.PotatoCount >= 3:
		GameManager.PotatoCount -= 3
		GameManager.PlayerSpeed += 0.75
		HealthTxt.text = str(GameManager.PlayerHP, " => ", (GameManager.PlayerHP + 10))
		StrengthTxt.text = str(GameManager.PlayerDmg, " => ", (GameManager.PlayerDmg + 2.5))
		SpeedTxt.text = str(GameManager.PlayerSpeed, " => ", (GameManager.PlayerSpeed + 0.75))
		JumpTxt.text = str(GameManager.PlayerJump, " => ", (GameManager.PlayerJump + 3))


func _on_jump_upgrade_b_pressed():
	#Jump upgrade
	if GameManager.PotatoCount >= 3:
		GameManager.PotatoCount -= 3
		GameManager.PlayerJump += 3
		HealthTxt.text = str(GameManager.PlayerHP, " => ", (GameManager.PlayerHP + 10))
		StrengthTxt.text = str(GameManager.PlayerDmg, " => ", (GameManager.PlayerDmg + 2.5))
		SpeedTxt.text = str(GameManager.PlayerSpeed, " => ", (GameManager.PlayerSpeed + 0.75))
		JumpTxt.text = str(GameManager.PlayerJump, " => ", (GameManager.PlayerJump + 3))


func _on_back_pressed():
	#Button to go back to the games
	ButtonSound.play()
	get_tree().change_scene_to_file("res://Assets/Scenes/Levels/Level 0.tscn")
