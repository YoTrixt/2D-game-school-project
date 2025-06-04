extends NinePatchRect
#Potato counter to show the Player the amount of potatoes they possess 
#Infinite loop that always updates the potato count

func _ready():
	GameManager.PotatoCounter = self
	update_potato_counter()
	$UpdateTimer.start()  # Starts the repeating timer

func update_potato_counter():
	$PotatoCount.text = str(GameManager.PotatoCount)

func _on_update_timer_timeout():
	update_potato_counter()
