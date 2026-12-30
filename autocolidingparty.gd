extends Node

# Anything with these words in its name gets NO collision
const NO_COLLISION_KEYWORDS = ["flower", "road", "terrain", "sapling", "leaves", "weed"]

# Anything with these words in its name gets a thin cylinder trunk hitbox
const TREE_KEYWORDS = ["tree", "pine", "oak", "cylinder"]

func _ready():
	apply_collisions(get_tree().current_scene)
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
	if mesh.mesh == null:
		return
	
	# 1. Skip if this mesh is ANYWHERE inside a Player or RigidBody3D
	var ancestor = mesh.get_parent()
	while ancestor != null:
		if ancestor is CharacterBody3D or ancestor is RigidBody3D:
			return
		ancestor = ancestor.get_parent()
	
	# 2. Skip if it already has a collision body
	for child in mesh.get_children():
		if child is StaticBody3D:
			return
			
	var mesh_name = mesh.name.to_lower()
	
	# 3. Skip flowers / foliage completely
	for word in NO_COLLISION_KEYWORDS:
		if word in mesh_name:
			return
	
	# 4. Give trees a thin cylinder trunk hitbox
	for word in TREE_KEYWORDS:
		if word in mesh_name:
			add_tree_collision(mesh)
			return
	
	# 5. Everything else gets exact-shape mesh collision
	mesh.create_trimesh_collision()

func add_tree_collision(mesh: MeshInstance3D):
	var body = StaticBody3D.new()
	var col = CollisionShape3D.new()
	var cylinder = CylinderShape3D.new()
	
	cylinder.radius = 0.1
	cylinder.height = 4.0
	
	col.shape = cylinder
	col.position.y = cylinder.height / 2.0
	
	body.add_child(col)
	body.top_level = true # Prevents Jolt Physics scale error
	mesh.add_child(body)
	body.global_position = mesh.global_position
