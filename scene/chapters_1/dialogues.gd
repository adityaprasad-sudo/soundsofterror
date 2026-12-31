extends Button

var check = true
var ishover = Chapter1Variables.hover
@export var normaltxt : String
var aftertext 

func _ready() -> void:
	text = normaltxt
	aftertext  =  "▮" + normaltxt
