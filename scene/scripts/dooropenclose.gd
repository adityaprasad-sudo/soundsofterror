extends Area3D
@export var anima : AnimationPlayer
var state = true
func toggle():
	if anima.is_playing():
		return
	if state == true:
		anima.play("open")
		state = false
	elif state == false:
		anima.play_backwards("open")
		state = true
		
		
