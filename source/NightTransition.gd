extends Node2D

func _ready() -> void:
	if Global.Night == 1:
		$text/tx_day.text = "KEY_NIGHTONE"
	if Global.Night == 2:
		$text/tx_day.text = "KEY_NIGHTTWO"
	if Global.Night == 3:
		$text/tx_day.text = "KEY_NIGHTTHREE"
	if Global.Night == 4:
		$text/tx_day.text = "KEY_NIGHTFOUR"
	if Global.Night == 5:
		$text/tx_day.text = "KEY_NIGHTFIVE"
	if Global.isOnNight6:
		$text/tx_day.text = "KEY_NIGHTSIX"
	if Global.isOnNight7:
		$text/tx_day.text = "KEY_NIGHTSEVEN"
	if Global.Night > 7:
		$text/tx_day.text = "how"
	HandleStaticAIValues()
	Global.isPowerOut = false
	Global.isCameraOn = false
	Global.isLDoorLocked = false
	Global.isRDoorLocked = false
	Global.isLLightOn = false
	Global.isRLightOn = false
	Global.isLDoorOn = false
	Global.isRDoorOn = false
	Global.NightHour = 12

func HandleStaticAIValues():
	if Global.Night == 5 and Global.isOnNight7:
		return
	if Global.Night == 1:
		Global.BonnieAILevel = 0
		Global.ChicaAILevel = 0
		Global.FreddyAILevel = 0
		Global.FoxyAILevel = 0
	if Global.Night == 2:
		Global.BonnieAILevel = 3
		Global.ChicaAILevel = 1
		Global.FreddyAILevel = 0
		Global.FoxyAILevel = 1
	if Global.Night == 3:
		Global.BonnieAILevel = 0
		Global.ChicaAILevel = 5
		Global.FreddyAILevel = 1
		Global.FoxyAILevel = 2
	if Global.Night == 4:
		Global.BonnieAILevel = 2
		Global.ChicaAILevel = 4
		Global.FreddyAILevel = randi_range(1, 2)
		Global.FoxyAILevel = 6
	if Global.Night == 5:
		Global.BonnieAILevel = 5
		Global.ChicaAILevel = 7
		Global.FreddyAILevel = 3
		Global.FoxyAILevel = 5
	if Global.Night == 5 and Global.isOnNight6:
		Global.BonnieAILevel = 10
		Global.ChicaAILevel = 12
		Global.FreddyAILevel = 4
		Global.FoxyAILevel = 6
# Is there a way to add images i genuinely wanna add that one image of the nigga crying that chemical sends everytime
# No
func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/LoadingScreen.tscn")
