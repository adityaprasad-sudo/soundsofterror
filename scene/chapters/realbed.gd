extends StaticBody3D

@export var bedbed : Label
@export var bedbed1 : Label
@export var script_chapter2 : Node3D
@export var script_chapte22 : Node3D
var bed = 0
var bed_con := false
func interact() :
	
	print("you pressed")
	bed_con = false
	if script_chapter2.timer == 6 :
		bed = 1
		bedbed.visible_ratio = 0.0
		bedbed.visible = true
		var tween = create_tween()
		tween.tween_property(bedbed, "visible_ratio",1.5,2.0)
	elif script_chapter2:
		bedbed1.visible_ratio = 0.0
		bedbed1.visible = true
		var tween = create_tween()
		tween.tween_property(bedbed1, "visible_ratio",1.5,2.0)

func _process(_delta: float) -> void:
	
	if Input.is_key_pressed(KEY_L) and bed == 1 and not bed_con:
		bed_con = true
		script_chapte22.timmer = 6
		print ("kkkkkkk")
		bedbed.visible_ratio = 0.0
		bedbed.visible = false
		$"../../../HorrorBackground".stop()
		$"../../../SharpScare".stop()
		$"../../../CalmEnd".play()

	elif Input.is_key_pressed(KEY_J) and bed == 1 and not bed_con:
		bed_con = true
		bed = 0
		script_chapter2.timer = 6
		bedbed.visible_ratio = 0.0
		bedbed.visible = false
	

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("moveup"):
		bedbed1.visible = 0.0
