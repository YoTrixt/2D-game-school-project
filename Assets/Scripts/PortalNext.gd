extends Area2D
class_name PortalNext
# Self explanatory, changes the scene to the next level

# General variables for animation + opening method
@export var Sprite : AnimatedSprite2D
@onready var Requirement = (3 * GameManager.CurrentLevel) + 3
var IsAvailable = false

func _ready():
	# Closes the the portals in the beginning unless the conditions are met for its opening
	close()
	if !IsAvailable:
		check_availability()
		$CheckTimer.start()

func check_availability():
	# Check if the Player has enough potatoes to venture further
	if !IsAvailable and GameManager.PotatoCount >= Requirement:
		open()

func open():
	# Opens the portals once the requirement is met
	IsAvailable = true
	$AnimatedSprite2D.play("Opening")
	await get_tree().create_timer(1).timeout
	$AnimatedSprite2D.play("Idle")

func close():
	# Closes the portal if the requirement isn't met
	if Requirement > GameManager.PotatoCount:
		IsAvailable = false

func _on_body_entered(body):
	# Changes scene if open and the Player character goes into the area
	if IsAvailable and body is PlayerController:
		GameManager.next_level()

func _on_check_timer_timeout():
	# Short timer to always check for availability (infinite loop)
	check_availability()
