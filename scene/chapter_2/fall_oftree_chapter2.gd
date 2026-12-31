extends StaticBody3D
@export var anime: AnimationPlayer
@export var hide0: StaticBody3D
func  _process(delta: float) -> void:
	if hide0.hide111 == 1:
		anime.play("fall_scare")
		$"../Door".play()
		hide0.hide111 = 0
	
