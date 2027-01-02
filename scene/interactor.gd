extends RayCast3D

@export var vehicle_label: Label
@export var prompt_label: Label
@export var ignorenode: Node3D
func _physics_process(_delta):
	if prompt_label:
		prompt_label.visible = false
	if vehicle_label:
		vehicle_label.visible = false	
	if is_colliding():
		
		var hit_object = get_collider()
		if hit_object != null and hit_object.has_method("interact") || hit_object.has_method("toggle"):
			if prompt_label:
				prompt_label.visible = true
		elif hit_object != null and hit_object.is_in_group("Vehicle") and Chapter1Variables.iscurrentcar == false:
			vehicle_label.visible = true
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and is_colliding():
		var hit_object = get_collider()
		print("laser hit", hit_object.name)
		if hit_object != null and hit_object.has_method("interact"):
			hit_object.interact()
