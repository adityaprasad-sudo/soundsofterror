extends Label3D

var red_layer: Label3D
var blue_layer: Label3D
var t1: float = 0.0
var t2: float = 0.0

func _ready() -> void:
	red_layer = _create_glitch_layer(Color("#ff004c"), -0.002)
	blue_layer = _create_glitch_layer(Color("#003cff"), -0.004)

func _create_glitch_layer(col: Color, z_offset: float) -> Label3D:
	var layer := duplicate(0) as Label3D
	layer.set_script(null)
	layer.modulate = col
	layer.modulate.a = 0.85
	layer.position = Vector3(0.0, 0.0, z_offset)
	layer.visible = false
	add_child(layer)
	return layer

func _process(delta: float) -> void:
	t1 = fmod(t1 + delta, 1.5)
	if t1 > 1.2:
		red_layer.visible = true
		red_layer.position = Vector3(randf_range(0.02, 0.05), randf_range(-0.01, 0.01), -0.002)
	else:
		red_layer.visible = false

	t2 = fmod(t2 + delta, 0.6)
	if t2 > 0.45:
		blue_layer.visible = true
		blue_layer.position = Vector3(randf_range(-0.05, 0.04), randf_range(-0.01, 0.01), -0.004)
	else:
		blue_layer.visible = false
