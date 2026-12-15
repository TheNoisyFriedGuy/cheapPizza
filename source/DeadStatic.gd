extends Node2D

func _ready() -> void:
	if Config.AspectRatio == 2:
		get_window().content_scale_aspect = Window.CONTENT_SCALE_ASPECT_KEEP_HEIGHT

func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/GameOver.tscn")
