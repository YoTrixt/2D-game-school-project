extends Node2D

var MasterVolume = GameManager.MasterVolume
@onready var Percentage = $Panel/TabContainer/Settings/Percentage

func _ready():
	MasterVolume = 50

func _on_master_volume_bar_scrolling():
	MasterVolume = $Panel/TabContainer/Settings/MasterVolumeBar.value
	print("The Master Volume is currently: ", MasterVolume, "%")
	Percentage.text = str(MasterVolume, "%")


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/StartMenu.tscn")
