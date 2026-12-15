extends Node2D
var isDebugShown: bool = false

func _process(delta: float) -> void:
	var fps = Performance.get_monitor(Performance.TIME_FPS) #TODO: CAN ANY FUCKING RETARD FIX THIS MESS
	$DebugMenu/BonnieAIDebug.text = str(Global.BonnieAILevel)
	$DebugMenu/CanBonnieJumpscare.text = str(Global.BonnieCanJumpscare)
	$DebugMenu/DynamicAudioVolume.text = str(Global.DynamicAudioDisplayText) + "db"
	$DebugMenu/BonnieLocationDebug.text = str(Global.BonnieLocation)
	$DebugMenu/ChicaAIDebug.text = str(Global.ChicaAILevel)
	$DebugMenu/ChicaLocationDebug.text = str(Global.ChicaLocation)
	$DebugMenu/CanChicaJumpscare.text = str(Global.ChicaCanJumpscare)
	$DebugMenu/FreddyAIDebug.text = str(Global.FreddyAILevel)
	$DebugMenu/FreddyLocationDebug.text = str(Global.FreddyLocation)
	$DebugMenu/CanFreddyJumpscare.text = str(Global.FreddyCanJumpscare)
	$DebugMenu/FoxyAIDebug.text = str(Global.FoxyAILevel)
	$DebugMenu/FoxyStateDebug.text = str(Global.FoxyState)
	$DebugMenu/FPSInfo.text = "FPS: %.8f" % fps # i'm going to touch you
	if Input.is_action_just_pressed("ShowDebug"):
		if not isDebugShown:
			$DebugMenu.show()
			isDebugShown = true
		else:
			$DebugMenu.hide()
			isDebugShown = false
