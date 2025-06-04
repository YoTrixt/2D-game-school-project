extends AudioStreamPlayer2D
#Added in order to make the game more interactive even in the menu

func _ready():
	#Loads the sound settings
	var linear = GameManager.MasterVolume / 100.0
	var db = -80.0 if linear == 0 else 20.0 * log(linear) / log(10)
	var ButtonClickSound = ButtonSound
	ButtonClickSound.stream = preload("res://Assets/Sounds/button-click-289742.mp3")
	ButtonClickSound.volume_db = db + 15
