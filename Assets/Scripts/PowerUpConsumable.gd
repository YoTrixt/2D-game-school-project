extends Node2D
class_name PowerUpConsumable

# A consumable that upgrades a random stat (half the effect of PowerUpShack)
var PowerUpAbility: int
var ScrollId: String
var State: String = "Available"  # Can be "Available" or "Not Available"

@onready var Sound = $PickUpSound

func _ready():
	# Load and apply sound settings
	var linear = GameManager.MasterVolume / 100.0
	var db = -80.0 if linear == 0 else 20.0 * log(linear) / log(10)
	Sound.stream = preload("res://Assets/Sounds/ding-sound-246413.mp3")
	Sound.volume_db = db + 20
	
	# Applies the unique id to the scroll
	ScrollId = generate_unique_id()
	if GameManager.ScrollStates == null:
		GameManager.ScrollStates = {}
	
	# Restore state if previously picked up
	if GameManager.ScrollStates.has(ScrollId):
		State = GameManager.ScrollStates[ScrollId]
	else:
		GameManager.ScrollStates[ScrollId] = State
	
	if State == "Not Available":
		$AnimatedSprite2D.play("Dead")
		$PickUpArea/CollisionShape2D.disabled = true

func generate_unique_id() -> String:
	# Generates a unique id
	var level_name = get_tree().current_scene.name
	var pos = global_position.round()
	return level_name + "_scroll_" + str(pos.x) + "_" + str(pos.y)

func _on_pick_up_area_body_entered(body):
	# Gets picked up by the Player Character on body enter
	if body is PlayerController and State == "Available":
		Sound.play()
		$AnimatedSprite2D.play("Consumed")
		State = "Not Available"
		GameManager.ScrollStates[ScrollId] = State

		PowerUpAbility = choose([1, 2, 3, 4])
		apply_power_up()
		await get_tree().create_timer(0.8).timeout

func choose(array):
	# Randomizing function
	array.shuffle()
	return array.front()

func apply_power_up():
	#Applies the correct power up and announces it using global variables
	match PowerUpAbility:
		1:
			GameManager.PlayerHP += 5
			GameManager.PowerUpGottenTxt = "You have received Health"
			print("Gave health")
		2:
			GameManager.PlayerDmg += 1
			GameManager.PowerUpGottenTxt = "You have received Strength"
			print("Gave strength")
		3:
			GameManager.PlayerSpeed += 0.4
			GameManager.PowerUpGottenTxt = "You have received Speed"
			print("Gave speed")
		4:
			GameManager.PlayerJump += 1
			GameManager.PowerUpGottenTxt = "You have received Jump"
			print("Gave jump")
	
	GameManager.PlayerBody.refresh_stats()
	GameManager.PowerUpGotten = true
