extends Node2D

func _on_fake_load_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/Gameplay.tscn")
	preload("res://spriteframes/OriginalFanSprites.tres")
	preload("res://spriteframes/OriginalSprites.tres")
	preload("res://spriteframes/RemasterFanSprites.tres")
	preload("res://spriteframes/RemasterSprites.tres")
	# Elementz are you mentally special
	# yeah
