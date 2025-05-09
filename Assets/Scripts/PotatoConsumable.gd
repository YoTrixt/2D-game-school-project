extends StaticBody2D

func _on_pick_up_area_body_entered(body):
	if body is PlayerController:
		GameManager.PotatoCount += 1
		$AnimatedSprite2D.play("Eaten")
		print("You have ", GameManager.PotatoCount, " potatoes!")
		await get_tree().create_timer(0.3).timeout
		queue_free()
