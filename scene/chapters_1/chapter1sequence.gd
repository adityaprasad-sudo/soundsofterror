extends Node3D
@export var player : CharacterBody3D
@export var vehicle: MVehicle3D
var variables = Chapter1Variables
@export var dialogue: Control
@export var dialoguetext: RichTextLabel
@export var objectivetext: Label
@export var sedanleavinganim : AnimationPlayer
@export var sedan : Node3D
var complete = false
func _ready() -> void:
	if variables.fridgedone == false:
		objectivewriter("Park the Car and Unload \n Groceries to fridge.")
var currentline : String = ""
func _process(delta: float) -> void:
	if variables.isstartingvehiclescene == true:
		showtypewriter("God, I love this road. Ten miles of nothing but pines and quiet.")
		dialogue.get_child(1).visible = false
		dialogue.get_child(2).visible = false
	elif variables.isstartingvehiclescene == false and variables.carvisiblecollide == true:
		showtypewriter("Huh. Nobody parks out here.")
	if variables.fridgedone == true and not complete:
		complete = true
		sedanleavinganim.play("going")
		await sedanleavinganim.animation_finished
		if is_instance_valid(sedan):
			sedan.queue_free()
	if variables.fridgedone == true:
		objectivewriter("heat the pizza in the fridge")
func showtypewriter(line: String):
	if currentline == line:
		return
	currentline = line
	dialoguetext.text = line
	dialoguetext.visible_characters = 0
	dialoguetext.start_typing()
var currentobjective : String = ""
func objectivewriter(line: String):
	if currentobjective == line:
		return
	currentobjective = line
	objectivetext.text = line
	objectivetext.visible_characters = 0
	objectivetext.start_typing()
