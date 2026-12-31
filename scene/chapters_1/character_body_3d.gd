extends CharacterBody3D

@export var objective1 = Label
@export var objective2 = Label
@export var objective3 = Label
@export var objective4 = Label
var sequence = 2

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x
		%Camera3D.rotation_degrees.x -= event.relative.y * 0.5
		get_node("Camera3D")
		%Camera3D.rotation_degrees.x = clamp(%Camera3D.rotation_degrees.x,-80,80)
	elif event.is_action_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _physics_process(delta):
	const speed = 7.0
	var input_direction_2D = Input.get_vector ("moveleft", "moveright", "moveup", "movedown")
	var input_direction_3D = Vector3(input_direction_2D.x, 0.0, input_direction_2D.y)
	var direction = transform.basis * input_direction_3D
	velocity.y -= 20.0 * delta
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	
	move_and_slide()
	
	if sequence == 0: 
		objective2.visible_ratio = 0
		objective1.visible_ratio = 0
		objective1.visible = true
		var tween = create_tween()
		tween.tween_property(objective1, "visible_ratio",1.0,1.0)
		
	elif sequence == 1:
		objective1.visible_ratio = 0
		objective2.visible_ratio = 0
		objective2.visible = true
		var tween = create_tween()
		tween.tween_property(objective2, "visible_ratio",1.0,1.0)
		
	elif sequence == 2:
		objective1.visible = false
		objective2.visible_ratio = 0
		objective3.visible_ratio = 0
		objective3.visible = true
		var tween = create_tween()
		tween.tween_property(objective3, "visible_ratio",1.0,1.0)
		
	elif sequence == 3:
		objective1.visible = false
		objective2.visible = false
		objective3.visible = false
		objective3.visible_ratio = 0
		objective4.visible_ratio = 0
		objective4.visible = true
		var tween = create_tween()
		tween.tween_property(objective4, "visible_ratio",1.0,1.0)
