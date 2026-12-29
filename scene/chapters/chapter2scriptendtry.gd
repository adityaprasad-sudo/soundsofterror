extends Node3D
@export var script_chapter2 : Node3D
@export var conf5 : Label
@export var objective8 : Label
@export var objective7 : Label
@export var objective6 : Label
@export var bedbed  : Label
@export var screen: MeshInstance2D
@export var end1   : Label
@export var end2   : Label
@export var end3   : Label
@export var tobe   : Label
@export var sleep  : Label
var timmer = 0
var K = 0
func _physics_process(delta: float) -> void:
	
	if script_chapter2.timer == 6 :
		if conf5:
			conf5.visible = false
			conf5.visible_ratio = 0.0
		

		if objective8:
			
			objective8.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(objective8, "visible_ratio",1.5,2.0)

		if objective7:
			objective7.visible = false
			objective7.visible_ratio = 0.0
	
		if K== 0:
			sleep.visible = true
			sleep.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(sleep , "visible_ratio",1.5,2.0)
			if Input.is_key_pressed(KEY_L):
				K = 1
		if K == 1:
			end1.visible = true
			end1.visible_ratio = 0.0
			sleep.visible = false
			sleep.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(end1, "visible_ratio",1.5,2.0)
			if objective8:
				objective8.visible = false
				objective8.visible_ratio = 0.0
			if screen:
				screen.visible = true
			if Input.is_key_pressed(KEY_J):
				K = 2
		
		if K==2:
			end1.visible = false
			end1.visible_ratio = 0.0
			end2.visible = true
			end2.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(end2, "visible_ratio",1.5,2.0)
			if Input.is_key_pressed(KEY_L):
				K = 3
		
		if K == 3:
			end2.visible = false
			end2.visible_ratio = 0.0
			end3.visible = true
			end3.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(end3, "visible_ratio",1.5,2.0)
			tobe.visible = true
			tobe.visible_ratio = 1.0
