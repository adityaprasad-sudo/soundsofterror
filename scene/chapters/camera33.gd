extends StaticBody3D
@export var script_chapter2 : Node3D
@export var place : Label
var camera3
func interact() :
	if script_chapter2.timer == 4:
		camera3 = 1
		place.visible_ratio = 0.0
		place.visible = true
		var tween = create_tween()
		tween.tween_property(place, "visible_ratio",1.0,2.0)
		$"../../SharpScare".play()
		
func _process(delta):
	if Input.is_action_pressed("moveup") :
		place.visible = false
		place.visible_ratio = 0.0
