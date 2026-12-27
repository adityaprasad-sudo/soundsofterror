extends Node3D
@export var anime: AnimationPlayer
func interact() :
	anime.play("doorr")
	$"../Door".play()
