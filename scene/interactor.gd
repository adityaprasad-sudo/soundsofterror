extends RayCast3D



@export var prompt_label: Label
@export var ignorenode: Node3D
func _physics_process(_delta):
	if prompt_label:
		prompt_label.visible = false
	if is_colliding():
		
		var hit_object = get_collider()
		if hit_object != null and hit_object.has_method("interact"):
			if prompt_label:
				prompt_label.visible = true
				print("Label visible in tree: ", prompt_label.is_visible_in_tree(), " | Text: '", prompt_label.text, "'")
			else:
				print("prompt_label is NULL!")
			
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and is_colliding():
		var hit_object = get_collider()
		print("laser hit", hit_object.name)
		if hit_object != null and hit_object.has_method("interact"):
			hit_object.interact()
