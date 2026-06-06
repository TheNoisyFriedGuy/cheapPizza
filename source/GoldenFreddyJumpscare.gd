extends Node2D


func _on_timer_timeout() -> void:
	#get_tree().change_scene_to_file("res://scenes/MainGameMenu.tscn")
	# Uncomment the line above and comment the one below if don't want the game to close after the jumpscare
	get_tree().quit()
