extends Panel
class_name TimeCounterPanel

var time: float = 0.0
var minutes: float = 0
var seconds: float = 0
var msec: float = 0
var Running: bool = false

func _ready():
	GameManager.StopWatch = self

func _process(delta):
	if Running and GameManager.PlayerAlive:
		time += delta
		msec = fmod(time, 1) * 100
		seconds = fmod(time, 60)
		minutes = fmod(time, 3600) / 60
		$Minutes.text = "%02d:" % minutes
		$Seconds.text = "%02d." % seconds
		$MSec.text = "%03d" % msec

func get_time_formated() -> String:
	return "%02d:%02d.%03d" % [minutes, seconds, msec]
