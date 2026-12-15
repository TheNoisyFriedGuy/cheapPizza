extends Node2D

var Sprite = 1

func _on_button_pressed() -> void:
	if Sprite == 1:
		Sprite = 2
		$Background.play("Remaster")
		$Camera2D/Label.text = "Sprites: Remaster"
	elif Sprite == 2:
		Sprite = 1
		$Background.play("Original")
		$Camera2D/Label.text = "Sprites: Original"

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("closeRDoor"):
		_on_button_pressed()
	if Input.is_action_just_pressed("ShowDebug"):
		_on_button_2_pressed()


func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Settings.tscn")
