extends Node3D
@export var player : CharacterBody3D
@export var vehicle: MVehicle3D
var variables = Chapter1Variables
@export var dialogue: Control
@export var dialoguetext: RichTextLabel
func _ready() -> void:
	pass
var currentline : String = ""
func _process(delta: float) -> void:
	if variables.isstartingvehiclescene == true:
		showtypewriter("God, I love this road. Ten miles of nothing but pines and quiet.")
		dialogue.get_child(1).visible = false
		dialogue.get_child(2).visible = false
	elif variables.isstartingvehiclescene == false and variables.carvisiblecollide == true:
		showtypewriter("Huh. Nobody parks out here.")
		
func showtypewriter(line: String):
	if currentline == line:
		return
	currentline = line
	dialoguetext.text = line
	dialoguetext.visible_characters = 0
	dialoguetext.start_typing()
	
