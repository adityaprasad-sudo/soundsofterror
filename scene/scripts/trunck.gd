
extends StaticBody3D
@export var animationplay : AnimationPlayer
var open = false
func toggle():
	if open == false:
		animationplay.play("ope")
		open = true
	else:
		animationplay.play_backwards("ope")
		open = false
