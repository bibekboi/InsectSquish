extends Node2D

@export var insect_scene: PackedScene = null
var spawn_interval: float = 2.0
var spawn_radius: float = 300.0

var timer: float = 0.0

func _process(delta):
	timer += delta
	if timer >= spawn_interval:
		timer = 0.0
		spawn_insect()

func spawn_insect():
	if insect_scene == null:
		return
	
	var insect_to_spawn = insect_scene.instantiate()
	#spawn at a random point around the edge of a circle
	var angle = randf() * TAU 
	var offset =Vector2(cos(angle), sin(angle)) * spawn_radius
	insect_to_spawn.global_position = global_position + offset
	
	get_parent().add_child(insect_to_spawn)
