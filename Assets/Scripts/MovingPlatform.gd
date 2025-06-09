extends Path2D
class_name MovingPlatform
# Moving platforms to make the map feel more alive.

# General variables
@export var PathFollow : PathFollow2D
@export var PathTime = 5.0
@export var Ease : Tween.EaseType
@export var Transition : Tween.TransitionType
@export var Looping = false

func _ready():
	# Onready starts the platform movement
	move_tween()

func move_tween():
	# Movement function
	var tween = get_tree().create_tween().set_loops()
	tween.tween_property(PathFollow, "progress_ratio", 1.0, PathTime).set_ease(Ease).set_trans(Transition)
	if !Looping:
		tween.tween_property(PathFollow, "progress_ratio", 0.0, PathTime).set_ease(Ease).set_trans(Transition)
	else:
		tween.tween_property(PathFollow, "progress_ratio", 0.0, 0).set_ease(Ease).set_trans(Transition)

func _on_cancel_attack_body_entered(body):
	# Cancels the ability to attack once the Player character is in the area in order to prevent falling through the platform.
	if body is PlayerController:
		GameManager.AllowAttack = false


func _on_cancel_attack_body_exited(body):
	# Gives back the ability to attack once the Player character leaves the area
	if body is PlayerController:
		GameManager.AllowAttack = true
