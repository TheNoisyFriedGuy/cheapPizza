extends Node2D


func _on_eye_appear_timeout() -> void:
	$Eyes.show()


func _on_change_to_menu_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/MainGameMenu.tscn")
