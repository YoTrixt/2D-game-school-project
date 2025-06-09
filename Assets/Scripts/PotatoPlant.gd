extends Node2D
# Interactable plant that drops the potato consumable for player pickup
# The plants have unique Ids in order to not respawn after scene deletion during scene change

# General variables
var PlantId: String
var State = "Available" # Not Available, Available, TransDown, TransUp
var PlayerInArea = false
var Potato = preload("res://Assets/Scenes/PotatoConsumable.tscn")

func _ready():
	# Onready gives the plants unique Ids
	PlantId = generate_unique_id()
	if GameManager.PlantStates.has(PlantId):
		State = GameManager.PlantStates[PlantId]
	else:
		GameManager.PlantStates[PlantId] = State

func generate_unique_id() -> String:
	# Function to generate said unique Ids
	var LevelName = get_tree().current_scene.name  # e.g., "Level 1"
	var Pos = global_position.round()  # Round to avoid float issues
	return LevelName + "_plant_" + str(Pos.x) + "_" + str(Pos.y)

func _process(_delta):
	# Handles the animations + potato spawning
	match State:
		"Not Available":
			$AnimatedSprite2D.play("Dead")
		"TransDown":
			$AnimatedSprite2D.play("Trans1")
		"Available":
			$AnimatedSprite2D.play("Idle")
			if PlayerInArea and Input.is_action_just_pressed("Interact"):
				State = "TransDown"
				SpawnPotato()
				$Transition.start()  # delay before becoming "Not Available"

func _on_range_body_entered(body):
	# Interactable zone
	if body is PlayerController:
		PlayerInArea = true


func _on_range_body_exited(body):
	# Non interactable
	if body is PlayerController:
		PlayerInArea = false

func _on_transition_timeout():
	# Transition for more alive animations + keeps the global state of those plants
	if State == "TransDown":
		State = "Not Available"
		GameManager.PlantStates[PlantId] = State

func SpawnPotato():
	# Spawns the potatoes
	var PotatoInstance = Potato.instantiate()
	PotatoInstance.global_position = $Marker2D.global_position
	await get_tree().create_timer(1).timeout
	get_parent().add_child(PotatoInstance)
