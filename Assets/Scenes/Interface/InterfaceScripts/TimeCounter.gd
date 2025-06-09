extends Panel
class_name TimeCounterPanel
# A fun time counter feature to compare with others in order to create competition in the game

# General variables
var time: float = 0.0
var minutes: float = 0
var seconds: float = 0
var msec: float = 0
var Running: bool = false

func _ready():
	# Global
	GameManager.StopWatch = self

func _process(delta):
	# Main function
	if Running and GameManager.PlayerAlive and !GameManager.MatchWon:
		time += delta
		msec = fmod(time, 1) * 100
		seconds = fmod(time, 60)
		minutes = fmod(time, 3600) / 60
		$Minutes.text = "%02d:" % minutes
		$Seconds.text = "%02d." % seconds
		$MSec.text = "%03d" % msec

func get_time_formated() -> String:
	# The format of the TimeCounter
	return "%02d:%02d.%03d" % [minutes, seconds, msec]
