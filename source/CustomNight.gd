extends Node2D

func _ready() -> void:
	await get_tree().create_timer(0.1).timeout
	UpdateCustomNightUI()

func UpdateCustomNightUI() -> void:
	$FreddyAI.text = str(Global.FreddyAILevel)
	$BonnieAI.text = str(Global.BonnieAILevel)
	$ChicaAI.text = str(Global.ChicaAILevel)
	$FoxyAI.text = str(Global.FoxyAILevel)

func _on_f_add_one_pressed() -> void:
	Global.FreddyAILevel = clamp(Global.FreddyAILevel + 1, 0, 20)
	UpdateCustomNightUI()

func _on_f_remove_one_pressed() -> void:
	Global.FreddyAILevel = clamp(Global.FreddyAILevel - 1, 0, 20)
	UpdateCustomNightUI()

func _on_b_add_one_pressed() -> void:
	Global.BonnieAILevel = clamp(Global.BonnieAILevel + 1, 0, 20)
	UpdateCustomNightUI()

func _on_b_remove_one_pressed() -> void:
	Global.BonnieAILevel = clamp(Global.BonnieAILevel - 1, 0, 20)
	UpdateCustomNightUI()

func _on_c_add_one_pressed() -> void:
	Global.ChicaAILevel = clamp(Global.ChicaAILevel + 1, 0, 20)
	UpdateCustomNightUI()

func _on_c_remove_one_pressed() -> void:
	Global.ChicaAILevel = clamp(Global.ChicaAILevel - 1, 0, 20)
	UpdateCustomNightUI()
	
func _on_fx_add_one_pressed() -> void:
	Global.FoxyAILevel = clamp(Global.FoxyAILevel + 1, 0, 20)
	UpdateCustomNightUI()

func _on_fx_remove_one_pressed() -> void:
	Global.FoxyAILevel = clamp(Global.FoxyAILevel - 1, 0, 20)
	UpdateCustomNightUI()

func _on_start_custom_night_pressed() -> void:
	if Global.FreddyAILevel == 1 and Global.BonnieAILevel == 9 and Global.ChicaAILevel == 8 and Global.FoxyAILevel == 7:
		get_tree().change_scene_to_file("res://scenes/GoldenFreddyJumpscare.tscn")
	else:
		Global.isOnNight7 = true
		get_tree().change_scene_to_file("res://scenes/NightTransition.tscn")
