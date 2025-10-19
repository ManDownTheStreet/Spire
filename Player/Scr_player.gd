extends CharacterBody2D

@export var movespd : float = 90
@export var Currentmovespd : float = 1

@export var GravitySpd : float = 10
@export var MaxFallSpd : float = 10

@export var JumpFrs : float = 200
@export var Airjump : float = 0
@export var Pound : float = 0

@export var direction : float = Input.get_axis("Left", "Right")

@onready var player = $Player

@onready var CanCyo : bool = true
@onready var CyoReset : bool = true

@onready var Fullscreen = 1

@onready var MovementType = 0

func _physics_process(delta: float) -> void:
	if get_tree().get_current_scene().get_node("Obj_Zipper").ZipActive == true:
		MovementType = 1
	else:
		MovementType = 0
		
	if MovementType == 0:
		#Jump

		if is_on_floor() == false:
			velocity.y += GravitySpd

		#Cyo time Prep

		if is_on_floor() == false && $Cyo.is_stopped() && CyoReset == true:
			var CyoTimer = 0.15
			$Cyo.start(CyoTimer)
			CyoReset = false
			CanCyo = true

		if CyoReset == false && $Cyo.is_stopped():
			CanCyo = false

		#Cyo time Active

		if CanCyo == true && Input.is_action_just_pressed("Jump"):
			velocity.y = -JumpFrs
			CanCyo = false

		#Cyo Reset

		if is_on_floor() == true:
			CyoReset = true

		#Air Jump

		if Airjump == 1 && CanCyo == false && Input.is_action_just_pressed("Jump") && is_on_floor() == false && get_tree().get_current_scene().get_node("Obj_Cut").JumpMode == 1:
			velocity.y = -JumpFrs
			Airjump = 0
			Engine.time_scale = 1
			get_tree().get_current_scene().get_node("Obj_Cut").CutWork = 1
			CyoReset = false
	
		#Reset

		if is_on_floor() == true:
			Airjump = 1
			Engine.time_scale = 1

		#Jump from Floor

		if is_on_floor() && Input.is_action_just_pressed("Jump"):
			velocity.y = -JumpFrs
			print("Jump from floor")
			CyoReset = false
			CanCyo = true

#Basic Movement

		@warning_ignore("shadowed_variable")
		var direction : float = Input.get_axis("Left", "Right")
		if direction < 0:
			$Sprite2D.flip_h = true
		
		
		
		elif direction > 0: 
			$Sprite2D.flip_h = false
		
		
		else:
			Currentmovespd = 1
		velocity.x = direction * (movespd * Currentmovespd)
		move_and_slide()

	if MovementType == 1:
		@warning_ignore("shadowed_variable_base_class")
		var velocity = Vector2.ZERO
		if Input.is_action_pressed("Right"):
			velocity.x += movespd
		if Input.is_action_pressed("Left"):
			velocity.x -= movespd
		if Input.is_action_pressed("Down"):
			velocity.y += movespd
		if Input.is_action_pressed("Jump"):
			velocity.y -= movespd

		velocity = velocity.normalized() * movespd

		position += velocity * delta

#Fullscreen
	if Input.is_action_just_pressed("Fullscreen"):
		if Fullscreen == 0:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
			Fullscreen = 1
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		Fullscreen = 0
