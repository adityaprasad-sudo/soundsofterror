extends CharacterBody3D

const SPEED = 7.0
const GRAVITY = 20.0
const MAX_BUMP_HEIGHT = 0.3 # Tallest bump the character will auto-jump over
@export var objective1 = Label
@export var objective2 = Label
@export var objective3 = Label
@export var objective4 = Label

@onready var camera = %Camera3D

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x
		camera.rotation_degrees.x -= event.relative.y * 0.5
		camera.rotation_degrees.x = clamp(camera.rotation_degrees.x, -80, 80)
	elif event.is_action_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _physics_process(delta):
	var input_direction_2D = Input.get_vector("moveleft", "moveright", "moveup", "movedown")
	var input_direction_3D = Vector3(input_direction_2D.x, 0.0, input_direction_2D.y)
	var direction = transform.basis * input_direction_3D

	if not is_on_floor():
		velocity.y -= GRAVITY * delta

	velocity.x = direction.x * SPEED
	velocity.z = direction.z * SPEED

	auto_jump_bump(delta)
	move_and_slide()
	
	#this area containts the sequencing 
	var timer = 0
	
	
	#this line is the end of sequencing 

func auto_jump_bump(delta: float):
	if not is_on_floor():
		return
	var horizontal_vel = Vector3(velocity.x, 0.0, velocity.z)
	if horizontal_vel.length() < 0.01:
		return

	var step_motion = horizontal_vel * delta
	# 1. Only run if something is blocking us in front
	if not test_move(global_transform, step_motion):
		return
	# 2. Don't jump if there's a low ceiling
	if test_move(global_transform, Vector3(0, MAX_BUMP_HEIGHT, 0)):
		return

	# 3. Check if it's clear at MAX_BUMP_HEIGHT (meaning it's a bump, not a full wall)
	var raised_transform = global_transform
	raised_transform.origin.y += MAX_BUMP_HEIGHT
	if not test_move(raised_transform, step_motion):
		# 4. Cast down onto the top of the bump to measure its exact height
		raised_transform.origin += step_motion
		var params = PhysicsTestMotionParameters3D.new()
		params.from = raised_transform
		params.motion = Vector3(0, -MAX_BUMP_HEIGHT, 0)
		var result = PhysicsTestMotionResult3D.new()

		if PhysicsServer3D.body_test_motion(get_rid(), params, result):
			# result.get_travel().y is negative, so adding it gives the bump's exact height
			var bump_height = MAX_BUMP_HEIGHT + result.get_travel().y
			if bump_height > 0.02:
				# 5. Calculate exact jump velocity to clear the bump (+ 0.05m clearance)
				velocity.y = sqrt(2.0 * GRAVITY * (bump_height + 0.05))
