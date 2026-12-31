extends Node

func _ready():
	# Run on the starting scene
	apply_collisions(get_tree().current_scene)
	# Automatically run whenever new nodes/scenes are added later
	get_tree().node_added.connect(_on_node_added)

func _on_node_added(node: Node):
	if node is MeshInstance3D:
		add_exact_collision(node)

func apply_collisions(node: Node):
	if node == null:
		return
	if node is MeshInstance3D:
		add_exact_collision(node)
	for child in node.get_children():
		apply_collisions(child)

func add_exact_collision(mesh: MeshInstance3D):
	# 1. Skip if it has no mesh
	if mesh.mesh == null:
		return
	
	# 2. Skip if this mesh is ANYWHERE inside a CharacterBody3D or RigidBody3D
	var ancestor = mesh.get_parent()
	while ancestor != null:
		if ancestor is CharacterBody3D or ancestor is RigidBody3D:
			return
		ancestor = ancestor.get_parent()
	
	# 3. Skip if it already has a collision body
	for child in mesh.get_children():
		if child is StaticBody3D:
			return
	
	# 4. Generate exact-shape mesh collision
	mesh.create_trimesh_collision()
