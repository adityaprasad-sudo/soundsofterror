extends RayCast3D

@export var label: Label
var car: Node = null

func _ready() -> void:
	await get_tree().process_frame
	car = get_tree().get_first_node_in_group("Player_car")
	if car:
		add_exception(car)

func _process(_delta: float) -> void:
	if label == null:
		return
	if car != null and car.is_current_veh and is_colliding():
		var hit_object = get_collider()
		label.visible = hit_object != null and hit_object.has_method("toggle")
	else:
		label.visible = false
func _unhandled_input(event: InputEvent) -> void:
	if car == null or not car.is_current_veh:
		return
	if not event.is_action_pressed("interact") or not is_colliding():
		return

	var hit := get_collider()
	if hit != null and hit.has_method("toggle"):
		hit.toggle()
		get_viewport().set_input_as_handled()
