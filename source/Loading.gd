extends Node2D

func _on_fake_load_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/Gameplay.tscn")
