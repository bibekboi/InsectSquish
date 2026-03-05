extends Area2D

@onready var target: Node2D = get_node("../center_object")
@onready var sprite: Sprite2D = $Sprite2D
@export var main_insect_sprite: Texture2D = null
@export var squished_insect_sprite: Texture2D = null

var insect_speed: float = 100.0
var is_insect_dead: bool = false

func _ready():
	input_pickable = true
	sprite.texture = main_insect_sprite
	var random_scale = randf_range(0.3, 0.5)
	sprite.scale = Vector2(random_scale, random_scale)
	
func _physics_process(delta):
	if target == null or is_insect_dead:
		return
	
	var distance = global_position.distance_to(target.global_position)
	if distance > 10:
		var direction = (target.global_position - global_position).normalized()
		global_position += direction.normalized() * insect_speed * delta
		rotation = direction.angle() + deg_to_rad(90)
	
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		die()

func die():
	if is_insect_dead:
		return
	is_insect_dead = true
	sprite.texture = squished_insect_sprite
	
	var tween = create_tween()
	tween.tween_interval(1.0)
	tween.tween_property(self, "modulate:a", 0.0, 0.5)
	tween.tween_callback(queue_free)
