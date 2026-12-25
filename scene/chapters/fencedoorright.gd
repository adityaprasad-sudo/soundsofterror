extends RigidBody3D

#@export var prompt_label2: Label
var click2 = 0
#func _ready() -> void:
#	if prompt_label2:
#		prompt_label2.visible = false
#	prompt_label2.visible_ratio = 0.0
func interact() :
	print("you pressed")
	click2 +=1
	if click2 % 2 != 0:
		rotation_degrees.y += 110.0
	
	if click2 % 2 == 0:
		rotation_degrees.y -= 110.0
