extends Area2D
#Onready variables
@onready var target: Node2D = get_node("../center_object")

#Insect Details
var insect_speed: float = randf_range(50.0, 150.0)
var insect_turn_speed: float = randf_range(0.1, 10.0) #lower will yield a wider curve
var velocity: Vector2 = Vector2.ZERO
var phase_offset: float

#Wiggle Details
var wiggle_strength: float = randf_range(20.0, 50.0)
var wiggle_speed: float = 6.0
var time_passed := 0.0

func _ready():
	phase_offset = randf_range(0.0, TAU)

func _physics_process(delta):
	if target == null:
		return
	
	time_passed += delta
	
	var desired_direction = (target.global_position - global_position).normalized()
	
	#Smoothly rotate velocity towards target
	velocity = velocity.lerp(desired_direction * insect_speed, insect_turn_speed * delta)
	
	#Adding wiggle
	var perp_insect_movement = Vector2(-velocity.y, velocity.x).normalized()
	var wiggle = perp_insect_movement * sin(time_passed * wiggle_speed + phase_offset) * wiggle_strength
	
	#Final movement
	var final_velocity = velocity + wiggle
	
	#Moving insect
	global_position += final_velocity * delta
	
	#Rotate insect
	if final_velocity.length() > 0:
			rotation = final_velocity.angle() + deg_to_rad(90)
