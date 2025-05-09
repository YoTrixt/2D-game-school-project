extends Node2D

var State = "Available" # Not Available, Available, TransDown, TransUp
var PlayerInArea = false

var Potato = preload("res://Assets/Scenes/PotatoConsumable.tscn")

func _ready():
	if State == "Not Available":
		$Respawn.start()

func _process(_delta):
	match State:
		"Not Available":
			$AnimatedSprite2D.play("Dead")
		"TransDown":
			$AnimatedSprite2D.play("Trans1")
		"TransUp":
			$AnimatedSprite2D.play("Trans2")
		"Available":
			$AnimatedSprite2D.play("Idle")
			if PlayerInArea and Input.is_action_just_pressed("PickUp"):
				State = "TransDown"
				SpawnPotato()
				$Transition.start()  # delay before becoming "Not Available"

func _on_range_body_entered(body):
	if body is PlayerController:
		PlayerInArea = true


func _on_range_body_exited(body):
	if body is PlayerController:
		PlayerInArea = false


func _on_respawn_timeout():
	if State == "Not Available":
		State = "TransUp"
		$Transition.start()  # delay before becoming "Available"


func _on_transition_timeout():
	if State == "TransDown":
		State = "Not Available"
		$Respawn.start()
	elif State == "TransUp":
		State = "Available"

func SpawnPotato():
	var PotatoInstance = Potato.instantiate()
	PotatoInstance.global_position = $Marker2D.global_position
	await get_tree().create_timer(1).timeout
	get_parent().add_child(PotatoInstance)
	
	await get_tree().create_timer(3).timeout
	$Respawn.start()
