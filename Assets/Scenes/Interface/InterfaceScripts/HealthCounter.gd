extends NinePatchRect
#Shows the health of the Player character
#Infinite loop that checks to always update the Player health

func _ready():
	# Onready properties
	GameManager.HealthCounter = self
	update_health_counter()
	$UpdateTimer.start()  # Starts the repeating timer

func update_health_counter():
	# Updates the health counter
	$HealthCount.text = str(GameManager.PlayerHP)
	if GameManager.PlayerHP < 0:
		$HealthCount.text = str(0)

func _on_update_timer_timeout():
	# Updates the counter after the timer timeout
	update_health_counter()
