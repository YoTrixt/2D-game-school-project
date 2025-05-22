extends NinePatchRect

func _ready():
	GameManager.PotatoCounter = self
	update_potato_counter()
	$UpdateTimer.start()  # Starts the repeating timer

func update_potato_counter():
	$PotatoCount.text = str(GameManager.PotatoCount)	

func _on_update_timer_timeout():
	update_potato_counter()
