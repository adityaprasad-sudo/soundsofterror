extends Node3D
@export var anime: AnimationPlayer
@export var dooropen : AudioStreamPlayer
var click = 0
#func _ready() -> void:
#	if prompt_label2:
#		prompt_label2.visible = false
#	prompt_label2.visible_ratio = 0.0
func interact() :
	print("you pressed")
	click +=1
	if click % 2 != 0:
		anime.play("open")
#		$"../DoorOpen".play()
		
	if click % 2 == 0:
		anime.play_backwards("open")
#		$"../DoorClose".play()

	
#	if prompt_label2:
#		prompt_label2.visible_ratio = 0.0
#		prompt_label2.visible = true

		
#	var tween = create_tween()
#	tween.tween_property(prompt_label2, "visible_ratio",1.0,2.0)
	
#func _unhandled_input(event: InputEvent) -> void:
#	if event.is_action_pressed("ui_cancel"):
#		prompt_label2.visible =0.0
	
	
