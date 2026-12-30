extends Control

@export var continueabel : Label
@export var initial : Label
@export var Title: Label
@export var description : Label
@export var more : Label
var currentscreen = 0

func _ready() -> void:
	countspace()

func countspace():
	if(currentscreen == 0):
		print("zero")
		initial.visible = true
		description.visible = false
		Title.visible = false
		continueabel.visible = false
	elif(currentscreen == 1):
		print("one")
		initial.visible = false
		description.visible = true
		Title.visible = false
		continueabel.visible = false
	else:
		print("two")
		initial.visible = false
		description.visible = false
		Title.visible = true
		more.visible = true
		continueabel.visible = false

func _unhandled_input(event: InputEvent) -> void:
	if(event.is_action_pressed("spacebar")):
		currentscreen = currentscreen + 1
		countspace()
	
	
