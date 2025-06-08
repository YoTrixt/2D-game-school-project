extends Node2D
#General information + settings tab for mastervolume scene

var MasterVolume: int
@onready var Percentage = $Panel/TabContainer/Settings/Percentage

func _ready():
	MasterVolume = 100
	GameManager.MasterVolume = MasterVolume

func _on_master_volume_bar_scrolling():
	MasterVolume = $Panel/TabContainer/Settings/MasterVolumeBar.value
	GameManager.MasterVolume = MasterVolume
	print("The Master Volume is currently: ", GameManager.MasterVolume, "%")
	Percentage.text = str(MasterVolume, "%")

func _input(_event):
	if Input.is_action_just_pressed("Back"):
		var BackButton: Button = get_node("Back")
		BackButton.emit_signal("pressed")

func _on_back_pressed():
	ButtonSound.play()
	get_tree().change_scene_to_file("res://Assets/Scenes/StartMenu.tscn")
