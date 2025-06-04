extends Node2D

func _ready():
	var PlayerCam = $Player/Camera2D
	PlayerCam.enabled = false
	GameManager.PlayerBody.set_physics_process(false)
	GameManager.DeathSceneStarted = true
	Potato_Counter.visible = false
	Health_Counter.visible = false
