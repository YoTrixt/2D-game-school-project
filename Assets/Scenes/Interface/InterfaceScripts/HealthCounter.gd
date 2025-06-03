extends NinePatchRect

func _ready():
	GameManager.HealthCounter = self
	update_health_counter()
	$UpdateTimer.start()  # Starts the repeating timer

func update_health_counter():
	$HealthCount.text = str(GameManager.PlayerHP)
	if GameManager.PlayerHP < 0:
		$HealthCount.text = str(0)

func _on_update_timer_timeout():
	update_health_counter()
