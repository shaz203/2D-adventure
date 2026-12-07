extends CharacterBody2D


var speed = 600
var gravity_force = 300
var jump_force=-250


@onready var animatedtree: AnimationTree = $AnimationTree
@onready var animatedspr: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	animatedtree.active = true

func _physics_process(delta: float) -> void:
	movement()
	gravity(delta)
	jump()
	move_and_slide()
	
func _process(delta: float) -> void:
		animation()
		attack()


func movement():
		# Movement for player
	var input_dir_2D=Input.get_vector("move_left","move_right","look_up","look_down")
	velocity.x = input_dir_2D.x*speed

func gravity(delta):
		# Add the gravity if not on the floor
	if not is_on_floor():
		velocity.y += gravity_force * delta
		
		
func jump():
	# jump of player
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y=jump_force


func animation():
	var input_dir_2D=Input.get_vector("move_left","move_right","look_up","look_down")

	if is_on_floor()==true and input_dir_2D.x !=0:
		animatedtree.set("parameters/conditions/is_moving",true)
	else:
		animatedtree.set("parameters/conditions/is_moving",false)
		
	if is_on_floor() == true and input_dir_2D.x ==0:
		animatedtree.set("parameters/conditions/idle",true)
	else: 
		animatedtree.set("parameters/conditions/idle",false)
		
	if is_on_floor()==false:
		animatedtree.set("parameters/conditions/in_air",true)
	else:
		animatedtree.set("parameters/conditions/in_air",false)
	
	if Input.is_action_just_pressed("sword_attack"):
		animatedtree.set("parameters/conditions/attack",true)
	else:
		animatedtree.set("parameters/conditions/attack",false)
	
	
func attack():
	if Input.is_action_just_pressed("sword_attack"):
		$sword/CollisionShape2D.disabled=false
		$sword/Timer.start()
		

func _on_timer_timeout() -> void:
	$sword/CollisionShape2D.disabled=true


func _on_sword_body_entered(body: Node2D) -> void:
	if body.get_collision_layer_value(3):
		body.take_damage()
