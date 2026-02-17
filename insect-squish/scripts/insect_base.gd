extends Area2D

@onready var target: Node2D = get_node("../center_object")

var insect_speed: float = 100.0

func _physics_process(delta):
	if target == null:
		return

	var distance = global_position.distance_to(target.global_position)

	if distance > 10:
		var direction = (target.global_position - global_position).normalized()
		global_position += direction.normalized() * insect_speed * delta

		rotation = direction.angle() + deg_to_rad(90)
