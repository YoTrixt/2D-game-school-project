extends Path2D
class_name MovingPlatform

@export var PathFollow : PathFollow2D
@export var PathTime = 5.0
@export var Ease : Tween.EaseType
@export var Transition : Tween.TransitionType
@export var Looping = false

func _ready():
	move_tween()

func move_tween():
	var tween = get_tree().create_tween().set_loops()
	tween.tween_property(PathFollow, "progress_ratio", 1.0, PathTime).set_ease(Ease).set_trans(Transition)
	if !Looping:
		tween.tween_property(PathFollow, "progress_ratio", 0.0, PathTime).set_ease(Ease).set_trans(Transition)
	else:
		tween.tween_property(PathFollow, "progress_ratio", 0.0, 0).set_ease(Ease).set_trans(Transition)


func _on_cancel_attack_body_entered(body):
	if body is PlayerController:
		GameManager.AllowAttack = false


func _on_cancel_attack_body_exited(body):
	if body is PlayerController:
		GameManager.AllowAttack = true
