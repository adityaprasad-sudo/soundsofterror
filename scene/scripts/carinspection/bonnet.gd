extends Area3D

@export var dialogue : RichTextLabel
@export var raycaster : RayCast3D
var isitit = false
var triggered : bool = false

func toggle() -> void:
	if triggered:
		raycaster.prompt_label.visible = false
		return
	triggered = true
	Chapter1Variables.inspectcarwindow = true
	dialogue.start_typing("Still warm. Someone just got here.")
