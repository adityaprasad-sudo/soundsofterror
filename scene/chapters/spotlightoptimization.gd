extends SpotLight3D

@export var active_distance : float = 10.0
@export var check_interval : float = 0.25

var timer : float = 0.0
var distsq : float

func _ready() -> void:

	light_energy = 6
	distsq = active_distance * active_distance
	timer = randf() * check_interval

func _process(delta: float) -> void:
	timer -= delta
	if timer > 0.0:
		return
	timer = check_interval

	var cam := get_viewport().get_camera_3d()
	if cam == null:
		return

	visible = global_position.distance_squared_to(cam.global_position) <= distsq
