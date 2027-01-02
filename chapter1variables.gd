extends Node

var evidence : int = 0
var isdoorlocked : bool = false
var iswindowclosed : bool = false
var trailcamspot : String = ""
var iscurrentcar : bool = false
var tolddale : bool = false
var phonebedroom : bool = false
var keyjacket : bool = false
var isstartingvehiclescene : bool = true
var hover : bool = false
var carvisiblecollide : bool = false
var lookatcar : bool = false
var inspectcarwindow : bool = false
var fridgedone : bool = false
var checkoutmap : bool = true
var dialoguetext : RichTextLabel = null
var inventory : Array[RigidBody3D] = [null,null]
func _process(delta: float) -> void:
	if(checkoutmap == false):
		evidence += evidence
