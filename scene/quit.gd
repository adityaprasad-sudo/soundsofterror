extends Area3D
@onready var label = $Label3D
var normaltxt = 'Quit'
var aftertext = '▮Quit'
func _ready() -> void:
	label.text = normaltxt
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
func _on_mouse_entered() -> void:
	label.text = aftertext
func _on_mouse_exited() -> void:
	label.text = normaltxt	
func _on_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		get_tree().quit()


func _on_settingsoptions_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	pass # Replace with function body.
