extends StaticBody2D
class_name PotatoConsumable
#The main consumable of the game that is needed to progress further into the game

func _on_pick_up_area_body_entered(body):
	#Function for the Player character to pick up/consume the potato + animations
	if body is PlayerController:
		$AnimatedSprite2D.play("Eaten")
		await get_tree().create_timer(1.0).timeout
		GameManager.PotatoCount += 1
		print("You have ", GameManager.PotatoCount, " potatoes!")
		await get_tree().create_timer(0.3).timeout
		GameManager.AllowDrop = true
		queue_free()
