extends CollisionShape3D
var camera1 = 0
@export var script_chapter2 : Node3D
@export var place = Label
func interact() :
	
	if script_chapter2.timer == 4:
		camera1 = 1
		place.visible_ratio = 0.0
		place.visible = true
		var tween = create_tween()
		tween.tween_property(place, "visible_ratio",1.0,2.0)
	
