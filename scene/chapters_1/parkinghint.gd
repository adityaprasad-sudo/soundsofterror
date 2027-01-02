extends Area3D

@export var label: Label3D
func _ready() -> void:
	body_entered.connect(carenter)


func carenter(body: Node3D):
	if not body.is_in_group("Player_car"):
		return
	if body.is_in_group("Vehicle"):
		label.visible = false
	else:
		label.visible = true	
