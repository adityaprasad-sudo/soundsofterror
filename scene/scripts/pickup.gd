extends RigidBody3D
@export var trunckslot: Marker3D
var intruck: bool = true

func _physics_process(_delta: float) -> void:
	if intruck and trunckslot:
		global_transform = trunckslot.global_transform
func toggle() -> void:
	intruck = false
	var player := get_tree().get_first_node_in_group("player")
	if player:
		player.pickupitem(self)
