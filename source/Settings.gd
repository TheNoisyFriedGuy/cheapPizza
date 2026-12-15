extends Node2D

func _ready() -> void:
	Save.load_game()
	HandleGreenText()
	HandleUnlocksButtons()

func HandleGreenText():
	if Config.RemasterSprites == true:
		$RemasteredSpritesText.modulate = Color(0, 255, 0)
		$OriginalSpritesText.modulate = Color(255, 255, 255)
	else:
		$RemasteredSpritesText.modulate = Color(255, 255, 255)
		$OriginalSpritesText.modulate = Color(0, 255, 0)
	if Config.ShowAdvancedTime == true:
		$ChronometerText.modulate = Color(0,255,0)
	else:
		$ChronometerText.modulate = Color(255, 255, 255)
	if Config.isPerspectiveOn == true:
		$PerspectiveText.modulate = Color(0,255,0)
	else:
		$PerspectiveText.modulate = Color(255, 255, 255)
	if Config.AspectRatio == 0:
		$WideAspectText.modulate = Color(0, 255, 0)
		$StretchText.modulate = Color(255, 255, 255)
		$UltrawideText.modulate = Color(255, 255, 255)
	elif Config.AspectRatio == 1:
		$WideAspectText.modulate = Color(255, 255, 255)
		$StretchText.modulate = Color(0, 255, 0)
		$UltrawideText.modulate = Color(255, 255, 255)
	elif Config.AspectRatio == 2:
		$WideAspectText.modulate = Color(255, 255, 255)
		$StretchText.modulate = Color(255, 255, 255)
		$UltrawideText.modulate = Color(0, 255, 0)
	if Config.Language == 0:
		$EnglishText.modulate = Color(0, 255, 0)
		$SpanishText.modulate = Color(255, 255, 255)
		$PortugueseText.modulate = Color(255, 255, 255)
		$ESPWarning.hide()
	elif Config.Language == 1:
		$EnglishText.modulate = Color(255, 255, 255)
		$SpanishText.modulate = Color(0, 255, 0)
		$PortugueseText.modulate = Color(255, 255, 255)
		$ESPWarning.show()
	elif Config.Language == 2:
		$EnglishText.modulate = Color(255, 255, 255)
		$SpanishText.modulate = Color(255, 255, 255)
		$PortugueseText.modulate = Color(0, 255, 0)
		$ESPWarning.hide()
	if Config.WindowMode == 0:
		$FullscreenText.modulate = Color(255, 255, 255)
		$WindowedText.modulate = Color(0, 255, 0)
		$BorderlessText.modulate = Color(255, 255, 255)
	elif Config.WindowMode == 1:
		$FullscreenText.modulate = Color(0, 255, 0)
		$WindowedText.modulate = Color(255, 255, 255)
		$BorderlessText.modulate = Color(255, 255, 255)
	elif Config.WindowMode == 2:
		$FullscreenText.modulate = Color(255, 255, 255)
		$WindowedText.modulate = Color(255, 255, 255)
		$BorderlessText.modulate = Color(0, 255, 0)

func _on_fullscreen_mouse_entered() -> void:
	$Arrow.position.y = 272
	$Arrow.position.x = 48
	$Bleep.play()


func _on_fullscreen_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = 48


func _on_windowed_mouse_entered() -> void:
	$Arrow.position.y = 320
	$Arrow.position.x = 48
	$Bleep.play()


func _on_windowed_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = 48


func _on_borderless_mouse_entered() -> void:
	$Arrow.position.y = 360
	$Arrow.position.x = 48
	$Bleep.play()


func _on_borderless_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = 48


func _on_unlocks_enter_mouse_entered() -> void:
	$Arrow.position.x = 968
	$Arrow.position.y = 64
	$Bleep.play()


func _on_unlocks_enter_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = 48


func _on_unlocks_enter_pressed() -> void:
	$Fades.play("UnlocksFadeIn")


func _on_original_sprites_mouse_entered() -> void:
	$Arrow.position.y = 512
	$Arrow.position.x = 48
	$Bleep.play()


func _on_original_sprites_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = 48


func _on_original_sprites_pressed() -> void:
	Config.RemasterSprites = false
	$SetOption.play()
	HandleGreenText()


func _on_remaster_sprites_mouse_entered() -> void:
	$Arrow.position.y = 568
	$Arrow.position.x = 48
	$Bleep.play()


func _on_remaster_sprites_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = 48


func _on_remaster_sprites_pressed() -> void:
	Config.RemasterSprites = true
	$SetOption.play()
	HandleGreenText()


func _on_comparison_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/SpriteComparison.tscn")

func _on_exit_to_menu_pressed() -> void:
	Save.save_game()
	get_tree().change_scene_to_file("res://scenes/MainGameMenu.tscn")


func _on_exit_to_menu_mouse_entered() -> void:
	$Arrow.position.y = 613
	$Arrow.position.x = 1040
	$Bleep.play()


func _on_exit_to_menu_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = 48


func _on_unlocks_exit_mouse_entered() -> void:
	$Arrow.position.y = 613
	$Arrow.position.x = 1040
	$Bleep.play()


func _on_unlocks_exit_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = 48


func _on_unlocks_exit_pressed() -> void:
	$Fades.play("UnlocksFadeOut")


func _on_chronometer_toggle_mouse_entered() -> void:
	$Arrow.position.y = 272
	$Arrow.position.x = 408
	$Bleep.play()


func _on_chronometer_toggle_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = -48


func _on_chronometer_toggle_pressed() -> void:
	if not Config.ShowAdvancedTime:
		Config.ShowAdvancedTime = true
		$SetOption.play()
		HandleGreenText()
	else:
		Config.ShowAdvancedTime = false
		$SetOption.play()
		HandleGreenText()


func _on_fullscreen_pressed() -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	Config.WindowMode = 1
	$SetOption.play()
	HandleGreenText()


func _on_windowed_pressed() -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, false)
	Config.WindowMode = 0
	$SetOption.play()
	HandleGreenText()


func _on_borderless_pressed() -> void:
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, true)
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	Config.WindowMode = 2
	$SetOption.play()
	HandleGreenText()


func _on_perspective_toggle_mouse_entered() -> void:
	$Arrow.position.y = 320
	$Arrow.position.x = 408


func _on_perspective_toggle_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = -48


func _on_perspective_toggle_pressed() -> void:
	if not Config.isPerspectiveOn:
		Config.isPerspectiveOn = true
		$SetOption.play()
		HandleGreenText()
	else:
		Config.isPerspectiveOn = false
		$SetOption.play()
		HandleGreenText()

func HandleUnlocksButtons():
	if Config.FreddyPlush:
		$Unlocks/Button1Sprite.play("On")
	else:
		$Unlocks/Button1Sprite.play("Off")
	if Config.BonniePlush:
		$Unlocks/Button2Sprite.play("On")
	else:
		$Unlocks/Button2Sprite.play("Off")
	if Config.ChicaPlush:
		$Unlocks/Button3Sprite.play("On")
	else:
		$Unlocks/Button3Sprite.play("Off")
	if Config.FoxyPlush:
		$Unlocks/Button4Sprite.play("On")
	else:
		$Unlocks/Button4Sprite.play("Off")
	if Config.Cheats:
		$Unlocks/Button5Sprite.play("On")
	else:
		$Unlocks/Button5Sprite.play("Off")

func _on_toggle_freddy_pressed() -> void:
	if not Config.FreddyPlush:
		Config.FreddyPlush = true
		HandleUnlocksButtons()
	else:
		Config.FreddyPlush = false
		HandleUnlocksButtons()


func _on_toggle_bonnie_pressed() -> void:
	if not Config.BonniePlush:
		Config.BonniePlush = true
		HandleUnlocksButtons()
	else:
		Config.BonniePlush = false
		HandleUnlocksButtons()

func _on_toggle_chica_pressed() -> void:
	if not Config.ChicaPlush:
		Config.ChicaPlush = true
		HandleUnlocksButtons()
	else:
		Config.ChicaPlush = false
		HandleUnlocksButtons()

func _on_toggle_foxy_pressed() -> void:
	if not Config.FoxyPlush:
		Config.FoxyPlush = true
		HandleUnlocksButtons()
	else:
		Config.FoxyPlush = false
		HandleUnlocksButtons()

func _on_toggle_cheats_pressed() -> void:
	if not Config.Cheats:
		Config.Cheats = true
		HandleUnlocksButtons()
	else:
		Config.Cheats = false
		HandleUnlocksButtons()


func _on_og_aspect_pressed() -> void:
	get_window().content_scale_aspect = Window.CONTENT_SCALE_ASPECT_KEEP
	$SetOption.play()
	Config.AspectRatio = 0
	HandleGreenText()


func _on_stretch_aspect_pressed() -> void:
	get_window().content_scale_aspect = Window.CONTENT_SCALE_ASPECT_IGNORE
	$SetOption.play()
	Config.AspectRatio = 1
	HandleGreenText()


func _on_ultrawide_aspect_pressed() -> void:
	get_window().content_scale_aspect = Window.CONTENT_SCALE_ASPECT_KEEP_HEIGHT
	$SetOption.play()
	Config.AspectRatio = 2
	HandleGreenText()


func _on_english_lang_mouse_entered() -> void:
	$Arrow.position.y = 508
	$Arrow.position.x = 416
	$Bleep.play()


func _on_english_lang_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = -48


func _on_leng_español_mouse_entered() -> void:
	$Arrow.position.y = 557
	$Arrow.position.x = 416
	$Bleep.play()


func _on_leng_español_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = -48


func _on_leng_español_pressed() -> void:
	TranslationServer.set_locale("es")
	$SetOption.play()
	Config.Language = 1
	HandleGreenText()


func _on_og_aspect_mouse_entered() -> void:
	$Arrow.position.y = 443
	$Arrow.position.x = 744
	$Bleep.play()

func _on_og_aspect_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = -48


func _on_stretch_aspect_mouse_entered() -> void:
	$Arrow.position.y = 492
	$Arrow.position.x = 744
	$Bleep.play()


func _on_stretch_aspect_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = -48


func _on_ultrawide_aspect_mouse_entered() -> void:
	$Arrow.position.y = 541
	$Arrow.position.x = 744
	$Bleep.play()


func _on_ultrawide_aspect_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = -48


func _on_english_lang_pressed() -> void:
	TranslationServer.set_locale("en")
	Config.Language = 0
	$SetOption.play()
	HandleGreenText()


func _on_unlock_everything_pressed() -> void:
	Global.Night = 5
	Global.BeatNight5 = true
	Global.BeatNight6 = true
	Global.BeatNight7 = true


func _on_ling_portuguese_mouse_entered() -> void:
	$Arrow.position.y = 615
	$Arrow.position.x = 416
	$Bleep.play()


func _on_ling_portuguese_mouse_exited() -> void:
	$Arrow.position.y = -48
	$Arrow.position.x = -48


func _on_ling_portuguese_pressed() -> void:
	TranslationServer.set_locale("pt_BR")
	Config.Language = 2
	$SetOption.play()
	HandleGreenText()
