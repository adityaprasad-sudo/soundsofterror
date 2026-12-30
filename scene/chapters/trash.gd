extends StaticBody3D

@export var prompt_label2: Label
@export var prompt_label3: Label
@export var rick: CharacterBody3D
var trash = 0
func _ready() -> void:
	if prompt_label2:
		prompt_label2.visible = false
		prompt_label2.visible_ratio = 0.0
		prompt_label3.visible = false
		prompt_label3.visible_ratio = 0.0

func interact() :
	print("you pressed")
	if prompt_label2:
		prompt_label2.visible_ratio = 0.0
		prompt_label2.visible = true
		var tween = create_tween()
		tween.tween_property(prompt_label2, "visible_ratio",1.0,3.0)
		trash = 1
	elif trash == 1:
		prompt_label2.visible = false
		prompt_label3.visible_ratio = 0.0
		prompt_label3.visible = true
		var tween = create_tween()
		tween.tween_property(prompt_label3, "visible_ratio",1.0,1.0)
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("moveup") and trash == 1:
		prompt_label2.visible = 0.0
		prompt_label3.visible = 0.0
		rick.sequence = 1
	
