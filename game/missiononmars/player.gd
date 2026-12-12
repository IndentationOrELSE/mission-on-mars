extends CharacterBody3D

@export var speed: float = 10
@export var gravity: float = 3.71
@export var jump_velocity: float = 7
@export var turn_speed: float = 2.5
@onready var anim_player: AnimationPlayer = $walkinganim/AnimationPlayer

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta
		
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity
		if anim_player.current_animation != "astronaut/jump":
			anim_player.play("astronaut/jump", 0.1, 1.5)
	
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	if input_dir.x != 0:
		rotate_y(-input_dir.x * turn_speed * delta)
	
	if (input_dir == Vector2.UP) or (input_dir == Vector2.DOWN):
		var forward := transform.basis.z
		velocity.x = forward.x * -speed * input_dir.y
		velocity.z = forward.z * -speed * input_dir.y
	else:
		velocity.x = 0
		velocity.z = 0
		
	move_and_slide()
	
	if not is_on_floor():
		pass
	elif input_dir.y != 0:
		var anim_speed := 1
		if speed > 10:
			anim_speed = 3
		if anim_player.current_animation != "mixamo_com":
			anim_player.play("mixamo_com", 0.2, anim_speed)
	else:
		if anim_player.current_animation != "astronaut/idle_anim":
			anim_player.play("astronaut/idle_anim", 0.2)
	
		
