extends StaticBody3D

@export var prompt_label2: Label
@export var pickknife = Node3D
@export var anime: AnimationPlayer
var knife = 0

func _ready() -> void:
	if prompt_label2:
		prompt_label2.visible = false
		prompt_label2.visible_ratio = 0.0


func interact() :
	print("you pressed")
#	if pickknife == 1 :
	knife += 1
	anime.play("knife")
	if knife == 2 :
		knife -= 1
		print("knife = " , knife)
		prompt_label2.visible_ratio = 0.0
		prompt_label2.visible = true
	
	if prompt_label2:
		prompt_label2.visible_ratio = 0.0
		prompt_label2.visible = true
		var tween = create_tween()
		tween.tween_property(prompt_label2, "visible_ratio",1.0,2.0)
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("moveup"):
		prompt_label2.visible =0.0
	
	
