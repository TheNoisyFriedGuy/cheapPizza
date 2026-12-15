extends Node2D

func _on_timer_timeout() -> void:
	$ScottIntro/AnimdudeRun.play("run")
#TODO: fix whatever this fucking corny intro is retard

func _on_timer_2_timeout() -> void:
	Global.RareScreen = randi_range(1, 10000)
	if Global.RareScreen <= 10000:
		get_tree().change_scene_to_file("res://scenes/MainGameMenu.tscn")
	if Global.RareScreen >= 9999:
		get_tree().change_scene_to_file("res://scenes/RareScreen.tscn")


func _on_skip_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/MainGameMenu.tscn")
