extends StaticBody3D

#@export var bedbed : Label
#@export var bedbed1 : Label
#@export var script_chapter2 : Node3D

func interact() :
	print("you pressed")
	
#	if script_chapter2.timer == 6 :
		
#		bedbed.visible_ratio = 0.0
#		bedbed.visible = true
#		var tween = create_tween()
#		tween.tween_property(bedbed, "visible_ratio",1.0,1.0)
#		script_chapter2.timer = 1
#		if Input.is_key_pressed(KEY_K):
#				script_chapter2.timer = 7
				
#		if Input.is_key_pressed(KEY_J):
#				script_chapter2.timer = 6
		
	
#	else:
#		bedbed1.visible_ratio = 0.0
#		bedbed1.visible = true
#		var tween = create_tween()
#		tween.tween_property(bedbed1, "visible_ratio",1.0,3.0)
		

#func _unhandled_input(event: InputEvent) -> void:
#	if event.is_action_pressed("moveup"):
#		bedbed.visible = 0.0
