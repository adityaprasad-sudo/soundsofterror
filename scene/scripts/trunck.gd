extends Area3D

@export var animationplay : AnimationPlayer
@export var open_angle : float = 45.0
@export var duration : float = 0.8
var open : bool = false
var closed_x : float
var tween : Tween

func _ready() -> void:
	closed_x = rotation_degrees.x

func toggle() -> void:
	open = not open
	var target_x := closed_x + open_angle if open else closed_x
	if tween and tween.is_running():
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self, "rotation_degrees:x", target_x, duration)

	if animationplay:
		if open:
			animationplay.play("ope")
		else:
			animationplay.play_backwards("ope")
