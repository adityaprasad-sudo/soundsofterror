extends Node3D
@export var camera1 : StaticBody3D
@export var camera2 : StaticBody3D
@export var camera3 : StaticBody3D
@export var script_chapter2 : Node3D
@export var horrr   : AudioStreamPlayer
var sing := false

func  _process(_delta):
	if camera1.camera1 == 1 and camera2.camera2 == 1 and camera3.camera3 == 1 and not sing:
		script_chapter2.timer = 5
		horrr.play()
		sing = true
		
