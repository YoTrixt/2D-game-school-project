extends Node2D

@onready var PlayerCam = $Player/Camera2D

func _ready():
	PlayerCam.enabled = true
	GameManager.PlayerBody.set_physics_process(true)
