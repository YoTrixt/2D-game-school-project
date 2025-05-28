extends StaticBody2D

class_name PotatoConsumable

func _on_pick_up_area_body_entered(body):
	if body is PlayerController:
		$AnimatedSprite2D.play("Eaten")
		await get_tree().create_timer(1.0).timeout
		GameManager.PotatoCount += 1
		print("You have ", GameManager.PotatoCount, " potatoes!")
		await get_tree().create_timer(0.3).timeout
		GameManager.AllowDrop = true
		queue_free()
