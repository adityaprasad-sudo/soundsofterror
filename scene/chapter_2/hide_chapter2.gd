extends Node3D

@export var cave : AudioStreamPlayer
@export var prompt_label2: Label
@export var prompt_label3: Label
@export var script_chapter2 : Node3D
var hide111 = 0
func _ready() -> void:
	
	if prompt_label2:
		prompt_label2.visible = false
		prompt_label2.visible_ratio = 0.0
	if prompt_label3:
		prompt_label3.visible = false
		prompt_label3.visible = 0.0


func interact() :
	print("you pressed")

	if script_chapter2.timer == 1.5 and prompt_label3 :
		prompt_label3.visible_ratio = 0.0
		prompt_label3.visible = true
		var tween = create_tween()
		tween.tween_property(prompt_label3, "visible_ratio",1.0,2.0)
		script_chapter2.timer = 2
		hide111 = 1
		
	else:
		prompt_label2.visible_ratio = 0.0
		prompt_label2.visible = true
		var tween = create_tween()
		tween.tween_property(prompt_label2, "visible_ratio",1.0,2.0)
		cave.play()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("moveup"):
		prompt_label2.visible =0.0
		prompt_label3.visible = 0.0
	
	
