extends Node3D
@export var camera1 : StaticBody3D
@export var camera2 : StaticBody3D
@export var camera3 : StaticBody3D
@export var script_chapter2 : Node3D


func  _process(delta):
	if camera1.camera1 == 1 and camera2.camera2 == 1 and camera3.camera3 == 1:
		script_chapter2.timer = 5
