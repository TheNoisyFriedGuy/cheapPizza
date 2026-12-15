extends Node2D

func _ready() -> void:
	Save.load_game()
	if Config.AspectRatio == 0:
		get_window().content_scale_aspect = Window.CONTENT_SCALE_ASPECT_KEEP
	if Config.AspectRatio == 1:
		get_window().content_scale_aspect = Window.CONTENT_SCALE_ASPECT_IGNORE
	if Config.AspectRatio == 2:
		get_window().content_scale_aspect = Window.CONTENT_SCALE_ASPECT_KEEP_HEIGHT
	if Config.WindowMode == 0:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, false)
	elif Config.WindowMode == 1:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	elif Config.WindowMode == 2:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, true)
	if Config.Language == 0:
		TranslationServer.set_locale("en")
	if Config.Language == 1:
		TranslationServer.set_locale("es")
	if Config.Language == 2:
		TranslationServer.set_locale("pt_BR")

func _on_button_pressed() -> void:
	$AnimationPlayer.play("FadeOut")
	$Timer.start()
	$Button.hide()


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/MainGameMenu.tscn")
	#get_tree().change_scene_to_file("res://scenes/IntroCredits.tscn")


func _on_cooldown_timeout() -> void:
	$Button.show()


func _on_end_timeout() -> void:
	_on_button_pressed()
