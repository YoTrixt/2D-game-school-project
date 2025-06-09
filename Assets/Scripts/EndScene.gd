extends Node2D
#The scene that plays when the player dies and the game is lost

func _ready():
	# Onready properties
	BgMusic.stop()
	Potato_Counter.visible = false
	Health_Counter.visible = false
	#Loads the sound settings
	var linear = GameManager.MasterVolume / 100.0
	var db = -80.0 if linear == 0 else 20.0 * log(linear) / log(10)
	var Sound = $AudioStreamPlayer2D
	Sound.volume_db = db + 15
	Sound.play()
