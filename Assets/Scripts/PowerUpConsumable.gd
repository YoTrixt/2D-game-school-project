extends Node2D
class_name PowerUpConsumable
#A consumable that upgrade a random stat without paying a price
#The consumable only has half of the effect of the actual PowerUpShack

#General variables
var PowerUpAbility
var ScrollId: String
var State = "Available" #Available / Not Available
@onready var Sound = $PickUpSound

func _ready():
	#Loads the sound settings
	var linear = GameManager.MasterVolume / 100.0
	var db = -80.0 if linear == 0 else 20.0 * log(linear) / log(10)
	Sound.stream = preload("res://Assets/Sounds/ding-sound-246413.mp3")
	Sound.volume_db = db + 20
	ScrollId = generate_unique_id()

	if GameManager.ScrollStates == null:
		GameManager.ScrollStates = {}

	# Check for previous state
	if GameManager.ScrollStates.has(ScrollId):
		State = GameManager.ScrollStates[ScrollId]
	else:
		GameManager.ScrollStates[ScrollId] = State

	# If already consumed, disable the sprite
	if State == "Not Available":
		$AnimatedSprite2D.play("Dead")
		$PickUpArea/CollisionShape2D.disabled = true


func generate_unique_id() -> String:
	#Function to generate said unique Ids
	var LevelName = get_tree().current_scene.name  # e.g., "Level 1"
	var Pos = global_position.round()  # Round to avoid float issues
	return LevelName + "_scroll_" + str(Pos.x) + "_" + str(Pos.y)

func _on_pick_up_area_body_entered(body):
	if body is PlayerController and State == "Available":
		Sound.play()
		$AnimatedSprite2D.play("Consumed")
		State = "Not Available"
		GameManager.ScrollStates[ScrollId] = State
		PowerUpAbility = choose([1, 2, 3, 4])
		consumed()
		await get_tree().create_timer(0.8).timeout


func choose(array):
	#Randomizer function
	array.shuffle()
	return array.front()

func consumed():
	if PowerUpAbility == 1:
		GameManager.PlayerHP += 5
		print("Gave health")
		GameManager.PlayerBody.refresh_stats()
	elif PowerUpAbility == 2:
		GameManager.PlayerDmg += 1
		print("Gave strength")
		GameManager.PlayerBody.refresh_stats()
	elif PowerUpAbility == 3:
		GameManager.PlayerSpeed += 0.4
		print("Gave speed")
		GameManager.PlayerBody.refresh_stats()
	elif PowerUpAbility == 4:
		GameManager.PlayerJump += 1 
		print("Gave jump")
		GameManager.PlayerBody.refresh_stats()
