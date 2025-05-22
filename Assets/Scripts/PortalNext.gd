extends Area2D
class_name PortalNext

@export var Sprite : AnimatedSprite2D
@onready var Requirement = (3 * GameManager.CurrentLevel) + 3

var IsAvailable = false

func _ready():
	close()
	if !IsAvailable:
		check_availability()
		$CheckTimer.start()

func check_availability():
	if not IsAvailable and GameManager.PotatoCount == Requirement:
		open()

func open():
	IsAvailable = true
	$AnimatedSprite2D.play("Opening")
	await get_tree().create_timer(1).timeout
	$AnimatedSprite2D.play("Idle")

func close():
	if Requirement < GameManager.PotatoCount:
		IsAvailable = false

func _on_body_entered(body):
	if IsAvailable and body is PlayerController:
		GameManager.next_level()

func _on_check_timer_timeout():
	check_availability()
