extends Node3D

@export var prompt_label2: Label
var hide1 = 0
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
		hide1 = 1

func _physics_process(delta: float) -> void:
	if hide1 == 1:
		hide1 = 1

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("moveup"):
		prompt_label2.visible =0.0
	
	
