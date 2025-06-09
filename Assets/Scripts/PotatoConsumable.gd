extends StaticBody2D
class_name PotatoConsumable
# The main consumable of the game that is needed to progress further into the game

# General variables
var CanBePicked: bool = true
@onready var Sound = $PickUpSound

func _ready():
	# Loads the sound settings
	var linear = GameManager.MasterVolume / 100.0
	var db = -80.0 if linear == 0 else 20.0 * log(linear) / log(10)
	Sound.stream = preload("res://Assets/Sounds/ding-sound-246413.mp3")
	Sound.volume_db = db + 20

func _on_pick_up_area_body_entered(body):
	# Function for the Player character to pick up/consume the potato + animations
	if body is PlayerController and CanBePicked:
		Sound.play()
		CanBePicked = false
		$AnimatedSprite2D.play("Eaten")
		await get_tree().create_timer(1.0).timeout
		GameManager.PotatoCount += 1
		print("You have ", GameManager.PotatoCount, " potatoes!")
		await get_tree().create_timer(0.3).timeout
		GameManager.AllowDrop = true
		queue_free()
