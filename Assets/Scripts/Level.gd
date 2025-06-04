extends Node2D
#Just a general code for the levels, mostly used for customization purposes

@onready var PlayerCam = $Player/Camera2D
@onready var Character = $Player/Character

func _ready():
	PlayerCam.enabled = true
	GameManager.PlayerBody.set_physics_process(true)
	GameManager.load_customization_to(Character)
