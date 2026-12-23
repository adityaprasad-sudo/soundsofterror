extends Area3D

@export var sprite: Sprite3D
@export var viewport: SubViewport

func _ready() -> void:
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	viewport.gui_disable_input = false
	
	if not input_event.is_connected(_on_input_event):
		input_event.connect(_on_input_event)
	if not mouse_entered.is_connected(_on_mouse_entered):
		mouse_entered.connect(_on_mouse_entered)
	if not mouse_exited.is_connected(_on_mouse_exited):
		mouse_exited.connect(_on_mouse_exited)

func _on_input_event(_camera: Node, event: InputEvent, event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventMouse:
		var localpos: Vector3 = sprite.to_local(event_position)
		var quadsize: Vector2 = Vector2(viewport.size) * sprite.pixel_size
		var ux: float = (localpos.x / quadsize.x) + 0.5
		var uy: float = 0.5 - (localpos.y / quadsize.y)
		var viewportpos: Vector2 = Vector2(ux, uy) * Vector2(viewport.size)
		
		var newevent: InputEvent = event.duplicate()
		newevent.position = viewportpos
		newevent.global_position = viewportpos
		viewport.push_input(newevent, true)
		
func _on_mouse_exited() -> void:
	viewport.notification(Node.NOTIFICATION_VP_MOUSE_EXIT)

func _on_mouse_entered() -> void:
	viewport.notification(Node.NOTIFICATION_VP_MOUSE_ENTER)
