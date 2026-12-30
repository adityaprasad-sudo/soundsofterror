extends Node3D

func _ready():
	addcollidable(self)

func addcollidable(node: Node):
	for child in node.get_children():
		if child is MeshInstance3D:
			if 'flower' in child.name.to_lower():
				flowerandsaplingcol(child)
			elif 'sapling' in child.name.to_lower():
				flowerandsaplingcol(child)
			elif 'cylinder' in child.name.to_lower():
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
func flowerandsaplingcol(mesh: MeshInstance3D):
	var body = StaticBody3D.new()
	var col = CollisionShape3D.new()
	var cylinder = CylinderShape3D.new()
	
	cylinder.radius =0
	cylinder.height = 0
	
	col.shape = cylinder
	col.position.y = cylinder.height / 2.0
	
	body.add_child(col)
	add_child(body)
	body.global_position = mesh.global_position	
