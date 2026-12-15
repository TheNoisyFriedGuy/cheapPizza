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
	$tx_night/tx_nightdisplay.text = str(Global.Night)
	if Global.BeatNight5:
		$Star1.show()
		$bt_sixthnight.show()
		$tx_sixthnight.show()
	if Global.BeatNight6:
		$Star2.show()
		$tx_customnight.show()
		$bt_customnight.show()
	if Global.BeatNight7:
		$Star3.show()
	Global.ResetAnimatronics()
	Global.isOnNight6 = false
	Global.isOnNight7 = false

func _on_bt_newgame_mouse_entered() -> void:
	$Arrow.position.y = 398.0
	$sfx_changeoption.play()


func _on_bt_newgame_mouse_exited() -> void:
	$Arrow.position.y = -58


func _on_bt_continue_mouse_entered() -> void:
	$Arrow.position.y = 470
	$sfx_changeoption.play()
	$tx_night.show()

func _on_bt_continue_mouse_exited() -> void:
	$Arrow.position.y = -58
	$tx_night.hide()


func _on_bt_newgame_pressed() -> void:
	ExecuteNewGame()
	$Timers/NewspaperEnd.start()
	Global.BeatNight5 = false
	Global.BeatNight6 = false
	Global.BeatNight7 = false
	Global.Night = 1
	Save.save_game()

func ExecuteNewGame():
	$NewspaperSequence.show()
	$AnimationPlayer.play("NewsFade")
	$Static.stop()
	$Static2.stop()
	$Static3.stop()
	$StaticScroll.stop()
	$Static/StaticLayer2.stop()
	$FreddyMenu/TwitchRest.stop()
	$FreddyMenu/TwitchTime.stop()
	$FreddyMenu/Fade.stop()


func _on_newspaper_end_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/NightTransition.tscn")


func _on_bt_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Credits.tscn")


func _on_bt_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Settings.tscn")


func _on_bt_sixthnight_mouse_entered() -> void:
	$Arrow.position.y = 545
	$sfx_changeoption.play()


func _on_bt_sixthnight_mouse_exited() -> void:
	$Arrow.position.y = -58


func _on_bt_customnight_mouse_entered() -> void:
	$Arrow.position.y = 613
	$sfx_changeoption.play()


func _on_bt_customnight_mouse_exited() -> void:
	$Arrow.position.y = -58

#TODO: FIX THIS FUCKING LGOGIICISDOPUVCJSD0IJG8DFGJ9IJGFOISDFHJGISDFHGIDFHIEFDUGRIUEDH9UDHUSDH I'M GOING TO KILL YOU ALL FUCKING GOOBAGS
func _on_bt_continue_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/NightTransition.tscn")


func _on_bt_sixthnight_pressed() -> void:
	Global.isOnNight6 = true
	get_tree().change_scene_to_file("res://scenes/NightTransition.tscn")

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Num7"):
		Global.Night += 1
		Save.save_game()


func _on_bt_customnight_pressed() -> void:
	$Static.stop()
	$Static2.stop()
	$Static3.stop()
	$StaticScroll.stop()
	$Static/StaticLayer2.stop()
	$FreddyMenu/TwitchRest.stop()
	$FreddyMenu/TwitchTime.stop()
	$FreddyMenu/Fade.stop()
	$AnimationPlayer.play("CustomFade")
