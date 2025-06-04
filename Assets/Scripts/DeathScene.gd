extends Node2D
#The scene that plays when the player dies and the game is lost

func _ready():
	var PlayerCam = $Player/Camera2D
	PlayerCam.enabled = false
	GameManager.PlayerBody.set_physics_process(false)
	GameManager.DeathSceneStarted = true
	Potato_Counter.visible = false
	Health_Counter.visible = false
