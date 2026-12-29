extends StaticBody3D

@export var anime: AnimationPlayer
var click = 0
func interact() :
	print("you pressed")
	click +=1
	if click % 2 != 0:
		anime.play("open4")
		$"../DoorOpen".play()
		
	if click % 2 == 0:
		anime.play_backwards("open4")
		$"../DoorClose".play()
