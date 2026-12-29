extends StaticBody3D

@export var prompt_label2: Label
@export var anime: AnimationPlayer
@export var script_chapter2 : Node3D
@export var knife2: Label
var knife = 0

func _ready() -> void:
	if prompt_label2:
		prompt_label2.visible = false
		prompt_label2.visible_ratio = 0.0


func interact() :
	print("you pressed")
	anime.play("knife")
	$"../KnifeSwirl".play()
	if prompt_label2:
		prompt_label2.visible_ratio = 0.0
		prompt_label2.visible = true
		var tween = create_tween()
		tween.tween_property(prompt_label2, "visible_ratio",1.5,2.0)
	
	if script_chapter2.timer == 5 :
		knife = 1
		knife2.visible_ratio = 0.0
		knife2.visible = true
		var tween = create_tween()
		tween.tween_property(knife2, "visible_ratio",1.5,2.0)
		anime.play("knife")
		
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("moveup"):
		prompt_label2.visible =0.0
	
	
