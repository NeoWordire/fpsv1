extends CharacterBody3D


const SPEED = 6.0
const SPRINT_SPEED = 15.0
const JUMP_VELOCITY = 14.5
const CAMERA_MOUSE_ROTATION_SPEED: float = 0.1

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		print(event.screen_relative)
		#global_rotation.z = 0	w  s w 
		quaternion *= Quaternion(Vector3.RIGHT, -deg_to_rad(event.relative.y) * CAMERA_MOUSE_ROTATION_SPEED)
		quaternion *= Quaternion(Vector3.UP, -deg_to_rad(event.relative.x) * CAMERA_MOUSE_ROTATION_SPEED)
		#rotate_y(-deg_to_rad(event.relative.x) * CAMERA_MOUSE_ROTATION_SPEED)
		global_rotation.z = 0	
	$CollisionShape3D.quaternion = Quaternion()
		
func _physics_process(delta: float) -> void:
	if !Input.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	else:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	# Add the gravity.
	if not is_on_floor():
		velocity.y += -9.9 * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	#var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var input_dir:= Input.get_vector("wasd_a", "wasd_d", "wasd_w", "wasd_s")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	#print(direction)
	#rotate_y(-deg_to_rad(input_dir.x))
	if direction:
		if Input.is_action_pressed("ui_shift"):
			velocity.x = direction.x * SPRINT_SPEED
			velocity.z = direction.z * SPRINT_SPEED
		else:
			velocity.x = direction.x * SPEED
			velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	move_and_slide()
