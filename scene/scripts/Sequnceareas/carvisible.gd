extends Area3D

@export var carmarker : Node3D
var done : bool = false

func _ready() -> void:
	body_entered.connect(carenter)
	body_exited.connect(cargone)

func carenter(body: Node3D) -> void:
	if done:
		Chapter1Variables.carvisiblecollide = false
		return
	if body.is_in_group("Vehicle"):
		done = true
		if body.cameraholder:
			body.cameraholder.startlook(carmarker)
		Chapter1Variables.isstartingvehiclescene = false
		Chapter1Variables.carvisiblecollide = true
		Chapter1Variables.inspectcarwindow = true

func cargone(body: Node3D) -> void:
	if body.is_in_group("Vehicle") and body.cameraholder:
		body.cameraholder.stoplook()
