extends Node2D

func _ready() -> void:
	if Global.FreddyAILevel >= 20 and Global.BonnieAILevel >= 20 and Global.ChicaAILevel >= 20 and Global.FoxyAILevel >= 20:
		Global.BeatNight7 = true
		Save.save_game() # could be worse

func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/MainGameMenu.tscn")
