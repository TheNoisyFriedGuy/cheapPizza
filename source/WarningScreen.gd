extends Node2D


func _on_button_pressed() -> void:
	$AnimationPlayer.play("FadeOut")
	$Timer.start()
	$Button.hide()


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/IntroCredits.tscn")
