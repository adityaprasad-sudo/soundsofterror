extends StaticBody3D

@export var anime: AnimationPlayer

var click = 0
func interact() :
	print("you pressed")
	click +=1
	if click % 2 != 0:
		anime.play("open5")

		
	if click % 2 == 0:
		anime.play_backwards("open5")
