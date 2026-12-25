extends RigidBody3D

var pickknife = 1
#@export var prompt_label2: Label
var click5 = 0
#func _ready() -> void:
#	if prompt_label2:
#		prompt_label2.visible = false
#	prompt_label2.visible_ratio = 0.0
func interact() :
	print("you pressed")
	click5 +=1
	if click5 % 2 != 0:
		rotation_degrees.y += 90.0
	
	if click5 % 2 == 0:
		rotation_degrees.y -= 90.0
