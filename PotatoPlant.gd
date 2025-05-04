extends Node2D

var State = "Available" # Not Available, Available, TransDown, TransUp
var PlayerInArea = false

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
