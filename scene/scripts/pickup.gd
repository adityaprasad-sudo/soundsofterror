extends RigidBody3D

func toggle() -> void:
	var player := get_tree().get_first_node_in_group("player")
	if player:
		player.pickupitem(self)
