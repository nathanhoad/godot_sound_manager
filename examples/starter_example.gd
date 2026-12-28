extends Node2D


@export var thing_scene: PackedScene


func _on_spawn_button_pressed() -> void:
	var thing: Node2D = thing_scene.instantiate()
	add_child(thing)
	thing.global_position = Vector2(randf_range(100, 1820), randf_range(100, 980))
