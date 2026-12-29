extends Node3D

func _ready():
	await get_tree().process_frame
	var fogmesh = get_tree().current_scene.find_child('_FogMeshI', true, false)
	if fogmesh:
		fogmesh.global_position = Vector3(0, -100, 0)
	addcollidable(self)
func addcollidable(node: Node):
	for child in node.get_children():
		if child.name == "Sky3D" or "fog" or "leaves" or "sapling" in child.name.to_lower():
			continue

		if child is MeshInstance3D:
			if "cylinder" in child.name.to_lower():
				addtreecol(child)
			else:
				child.create_trimesh_collision()

		addcollidable(child)
func addtreecol(mesh: MeshInstance3D):
	var body = StaticBody3D.new()
	var col = CollisionShape3D.new()
	var cylinder = CylinderShape3D.new()
	
	cylinder.radius = 0.1
	cylinder.height = 4.0
	
	col.shape = cylinder
	col.position.y = cylinder.height / 2.0
	
	body.add_child(col)
	add_child(body)
	body.global_position = mesh.global_position
