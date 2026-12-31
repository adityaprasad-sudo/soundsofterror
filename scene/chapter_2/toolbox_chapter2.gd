extends StaticBody3D

@export var prompt_label2: Label
@export var script_chapter2 : Node3D
@export var tool2: Label

var tool=0.0
func _ready() -> void:
	if prompt_label2:
		prompt_label2.visible = false
		prompt_label2.visible_ratio = 0.0


func interact() :
	print("you pressed")
	if prompt_label2:
		prompt_label2.visible_ratio = 0.0
		prompt_label2.visible = true
		var tween = create_tween()
		tween.tween_property(prompt_label2, "visible_ratio",1.0,2.0)
	
	if script_chapter2.timer == 5 :
		tool = 1.0
		tool2.visible_ratio = 0.0
		tool2.visible = true
		var tween = create_tween()
		tween.tween_property(tool2, "visible_ratio",1.5,2.0)
		
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("moveup"):
		prompt_label2.visible =0.0
	
	
