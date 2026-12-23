extends Area3D
@onready var label = $Label3D
var normaltxt = '<'
var aftertext = '<<-'
func _ready() -> void:
	label.text = normaltxt
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
func _on_mouse_entered() -> void:
	label.text = aftertext
func _on_mouse_exited() -> void:
	label.text = normaltxt
@export var camera: Camera3D
@export var markerinitial: Marker3D
@export var dura: float = 0.5
func _on_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		if camera == null or markerinitial == null:
			return
		var anima := create_tween()
		anima.set_parallel(true)
		anima.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		anima.tween_property(camera, "global_position", markerinitial.global_position, dura)
		anima.tween_property(camera, "global_rotation", markerinitial.global_rotation, dura)
