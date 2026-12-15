extends Node2D

var PowerTime: float = 0.0
var PreviousUsage: int = 1

func _ready() -> void:
	HandleRemasterSprites()
	$HUD/Power.text = str(Global.power)
	if Config.ShowAdvancedTime:
		$HUD/AdvancedTime.show()
	else:
		$HUD/AdvancedTime.hide()
	Global.usage = 1
	PreviousUsage = 1
	HandleUsageSprites()
	Global.power = 99
	Global.CurrentCamera = 1
	if Global.isOnNight6:
		$HUD/Night.text = "6"
	elif Global.isOnNight7:
		$HUD/Night.text = "7"
	else:
		$HUD/Night.text = str(Global.Night)
	if Config.isPerspectiveOn:
		$Perspective.show()
	else:
		$Perspective.hide()
	if Config.Cheats:
		$Timers/GeneralHours.wait_time = 44.5
	else:
		$Timers/GeneralHours.wait_time = 89.0
	HandlePhoneGuy()
	HandlePlushies()
	if Config.AspectRatio == 2:
		get_window().content_scale_aspect = Window.CONTENT_SCALE_ASPECT_KEEP

func HandlePlushies():
	if Config.FreddyPlush:
		$PlushSprites/FreddyPlushie.show()
	if Config.BonniePlush:
		$PlushSprites/BonniePlushie.show()
	if Config.ChicaPlush:
		$PlushSprites/ChicaPlushie.show()
	if Config.FoxyPlush:
		$PlushSprites/FoxyPlushie.show()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("closeLDoor"):
		_on_left_door_pressed()
	if Input.is_action_just_pressed("closeRDoor"):
		_on_right_door_pressed()
	if Input.is_action_just_pressed("toggleLLight"):
		_on_left_light_pressed()
	if Input.is_action_just_pressed("toggleRLight"):
		_on_right_light_pressed()
	if Input.is_action_just_pressed("camToggle"):
		_on_camera_toggle_pressed()
	if Input.is_action_just_pressed("SkipNight"):
		KillTheEntireGame()
	$HUD/Hour.text = str(Global.NightHour)
	Global.DynamicAudioDisplayText = $Audio/DynamicAmbiance.volume_db
	HandleDynamicAudio()
	if Global.power >= 0:
		PowerTime += delta
		var DrainTarget: float = 10.0
		if Global.usage == 2:
			DrainTarget = 5.0
		elif Global.usage == 3:
			DrainTarget = 3.33
		elif Global.usage == 4:
			DrainTarget = 2.5
		elif Global.usage >= 5:
			DrainTarget = 2.0
			
		if PowerTime >= DrainTarget:
			PowerTime = 0.0
			if not Config.Cheats:
				Global.power -= 1
			if Global.power >= 0:
				$HUD/Power.text = str(Global.power)
			else:
				$HUD/Power.text = "0"
			if Global.power == -1:
				KillOffice()
	$HUD/Power.text = str(Global.power)

func HandleRemasterSprites():
	if Config.RemasterSprites:
		$OfficeSprites.sprite_frames = load("res://spriteframes/RemasterSprites.tres")
		$OfficeFan.hide()
		$OfficeFanRemaster.show()
	else:
		$OfficeSprites.sprite_frames = load("res://spriteframes/OriginalSprites.tres")
		$OfficeFan.show()
		$OfficeFanRemaster.hide()

func HandleLButtonSprites() -> void:
	if Global.isLDoorOn and Global.isLLightOn:
		$DoorButtons/LeftButtons.play("DoorLight")
	elif Global.isLLightOn:
		$DoorButtons/LeftButtons.play("Light")
	elif Global.isLDoorOn:
		$DoorButtons/LeftButtons.play("Door")
	else:
		$DoorButtons/LeftButtons.play("Main")

func HandleRButtonSprites() -> void:
	if Global.isRDoorOn and Global.isRLightOn:
		$DoorButtons/RightButtons.play("DoorLight")
	elif Global.isRLightOn:
		$DoorButtons/RightButtons.play("Light")
	elif Global.isRDoorOn:
		$DoorButtons/RightButtons.play("Door")
	else:
		$DoorButtons/RightButtons.play("Main")

func HandleOfficeSprites() -> void:
	if Global.isLLightOn and Global.isBonnieOnDoor == true:
		$OfficeSprites.play("LeftBonnie")
		if not $Audio/WindowScare.playing:
			$Audio/WindowScare.play()
	elif Global.isRLightOn and Global.isChicaOnDoor == true:
		$OfficeSprites.play("RightChica")
		if not $Audio/WindowScare.playing:
			$Audio/WindowScare.play()
	elif Global.isLLightOn:
		$OfficeSprites.play("LeftLight")
	elif Global.isRLightOn:
		$OfficeSprites.play("RightLight")
	else:
		$OfficeSprites.play("MainOffice")

func HandleLDoorSprites() -> void:
	if not Global.isLDoorOn:
		$Doors/LeftDoor.play_backwards("CloseL")
	else:
		$Doors/LeftDoor.play("CloseL")

func HandleRDoorSprites():
	if not Global.isRDoorOn:
		$Doors/RightDoor.play_backwards("CloseR")
	else:
		$Doors/RightDoor.play("CloseR")

func HandleUsageSprites():
	var CalculateUsage: int = 1
	if Global.isLDoorOn: CalculateUsage += 1
	if Global.isRDoorOn: CalculateUsage += 1
	if Global.isLLightOn or Global.isRLightOn: CalculateUsage += 1
	if Global.isCameraOn: CalculateUsage += 1
	Global.usage = CalculateUsage
	if Global.usage != PreviousUsage:
		var OldTarget: float = 10.0
		if PreviousUsage == 2: OldTarget = 5.0
		elif PreviousUsage == 3: OldTarget = 3.33
		elif PreviousUsage == 4: OldTarget = 2.5
		elif PreviousUsage >= 5: OldTarget = 2.0
		var NewTarget: float = 10.0
		if Global.usage == 2: NewTarget = 5.0
		elif Global.usage == 3: NewTarget = 3.33
		elif Global.usage == 4: NewTarget = 2.5
		elif Global.usage >= 5: NewTarget = 2.0
		PowerTime = (PowerTime / NewTarget) * NewTarget # ARRAYS EXIST YOU DIPSHIT
		PreviousUsage = Global.usage
	if Global.usage == 1:
		$HUD/UsageSprite.play("1")
	elif Global.usage == 2:
		$HUD/UsageSprite.play("2")
	elif Global.usage == 3:
		$HUD/UsageSprite.play("3")
	elif Global.usage == 4:
		$HUD/UsageSprite.play("4")
	elif Global.usage >= 5:
		$HUD/UsageSprite.play("5")

func _on_honk_pressed() -> void:
	$Audio/Honk.play()

func _on_left_light_pressed() -> void:
	if Global.isLDoorLocked == true:
		$Audio/Error.play()
		return
	Global.isLLightOn = not Global.isLLightOn
	Global.isRLightOn = false
	if Global.isLLightOn:
		$Audio/LeftLight.play()
	else:
		$Audio/LeftLight.stop()
	$Audio/RightLight.stop()
	HandleOfficeSprites()
	HandleLButtonSprites()
	HandleRButtonSprites()
	HandleUsageSprites()

func _on_left_door_pressed() -> void:
	if Global.isLDoorLocked == true:
		$Audio/Error.play()
		return
	Global.isLDoorOn = not Global.isLDoorOn
	HandleLDoorSprites()
	HandleLButtonSprites()
	$Audio/DoorClose.play()
	HandleUsageSprites()

func _on_right_light_pressed() -> void:
	if Global.isRDoorLocked == true:
		$Audio/Error.play()
		return
	Global.isRLightOn = not Global.isRLightOn
	Global.isLLightOn = false
	if Global.isRLightOn:
		$Audio/RightLight.play()
	else:
		$Audio/RightLight.stop()
	$Audio/LeftLight.stop()
	HandleOfficeSprites()
	HandleRButtonSprites()
	HandleLButtonSprites()
	HandleUsageSprites()

func _on_right_door_pressed() -> void:
	if Global.isRDoorLocked == true:
		$Audio/Error.play()
		return
	Global.isRDoorOn = not Global.isRDoorOn
	HandleRDoorSprites()
	HandleRButtonSprites()
	$Audio/DoorClose.play()
	HandleUsageSprites()

func _on_camera_enter_timeout() -> void:
	$HUD/CameraHandler.show()
	$Audio/OfficeFan.volume_db = -16.0
	$HUD/CameraHandler/Static2.play("default")
	$HUD/CameraHandler/Bleep.play()
	if Global.isLLightOn or Global.isRLightOn:
		Global.isLLightOn = false
		Global.isRLightOn = false
		HandleLButtonSprites()
		HandleRButtonSprites()
		HandleOfficeSprites()
		$Audio/LeftLight.stop()
		$Audio/RightLight.stop()
	HandleUsageSprites()

func _on_camera_toggle_pressed() -> void:
	if not Global.isCameraOn:
		$OfficeFan.hide()
		$OfficeFanRemaster.hide()
		$HUD/CameraEnter.start()
		$Audio/EnterCamera.play()
		$HUD/MonitorAnimation.play("default")
		Global.isCameraOn = true
	else:
		if Global.BonnieCanJumpscare:
			BonnieJumpscare()
			$HUD/CameraHandler.hide()
			$Audio/OfficeFan.volume_db = -8.0
			$Audio/CloseCamera.play()
			$HUD/MonitorAnimation.play("put_down")
			$HUD/CameraEnter.stop()
			Global.isCameraOn = false
		elif Global.ChicaCanJumpscare:
			ChicaJumpscare()
			$HUD/CameraHandler.hide()
			$Audio/OfficeFan.volume_db = -8.0
			$Audio/CloseCamera.play()
			$HUD/MonitorAnimation.play("put_down")
			$HUD/CameraEnter.stop()
			Global.isCameraOn = false
		else:
			$OfficeFan.show()
			if Config.RemasterSprites == true:
				$OfficeFanRemaster.show()
			$HUD/CameraHandler.hide()
			$Audio/OfficeFan.volume_db = -8.0
			$Audio/CloseCamera.play()
			$HUD/MonitorAnimation.play("put_down")
			$HUD/CameraEnter.stop()
			Global.isCameraOn = false
	HandleUsageSprites()

func BonnieJumpscare():
	$OfficeFan.hide()
	$OfficeFanRemaster.hide()
	$OfficeSprites.stop()
	$OfficeSprites.frame = 0
	if Config.RemasterSprites == true:
		$Jumpscares.show()
		$Jumpscares.play("BonnieJumpscareRemaster")
	else:
		$Jumpscares.show()
		$Jumpscares.play("BonnieJumpscare")
	$Audio/Jumpscare.play()
	$Timers/JumpscareTimer.start()
	$PlushSprites/FreddyPlushie.hide()
	$PlushSprites/BonniePlushie.hide()
	$PlushSprites/ChicaPlushie.hide()
	$PlushSprites/FoxyPlushie.hide()

func ChicaJumpscare():
	$OfficeFan.hide()
	$OfficeFanRemaster.hide()
	$Jumpscares.show()
	$Jumpscares.play("ChicaJumpscare")
	$Audio/Jumpscare.play()
	$Timers/JumpscareTimer.start()
	$PlushSprites/FreddyPlushie.hide()
	$PlushSprites/BonniePlushie.hide()
	$PlushSprites/ChicaPlushie.hide()
	$PlushSprites/FoxyPlushie.hide()

func FreddyJumpscare() -> void:
	if Global.isCameraOn:
		_on_camera_toggle_pressed()
	$OfficeFan.hide()
	$OfficeFanRemaster.hide()
	if Config.RemasterSprites == true:
		$Jumpscares.show()
		$Jumpscares.play("FreddyJumpscareRemaster")
	else:
		$Jumpscares.show()
		$Jumpscares.play("FreddyJumpscare")
	$Audio/Jumpscare.play()
	$Timers/JumpscareTimer.start()
	$PlushSprites/FreddyPlushie.hide()
	$PlushSprites/BonniePlushie.hide()
	$PlushSprites/ChicaPlushie.hide()
	$PlushSprites/FoxyPlushie.hide()

func FoxyJumpscare():
	if Global.isCameraOn:
		_on_camera_toggle_pressed()
	if Config.RemasterSprites:
		$FoxyJumpscareRemaster.show()
		$FoxyJumpscareRemaster.play("default")
	else:
		$Jumpscares.show()
		$Jumpscares.play("FoxyJumpscare")
	$Audio/Jumpscare.play()
	$Timers/JumpscareTimer.start()

func JumpscareEnded() -> void:
	get_tree().change_scene_to_file("res://scenes/DeadStatic.tscn")

func HandleDynamicAIValues():
	if Global.NightHour == 2:
		Global.BonnieAILevel += 1
	if Global.NightHour == 3:
		Global.BonnieAILevel += 1
		Global.ChicaAILevel += 1
		Global.FoxyAILevel += 1
	if Global.NightHour == 4:
		Global.BonnieAILevel += 1
		Global.ChicaAILevel += 1
		Global.FoxyAILevel += 1 # A veces siento ganas de matar a golpes al que hizo esto

func _on_twelve_to_one_timeout() -> void:
	Global.NightHour = 1
	$Timers/GeneralHours.start()
	HandleDynamicAIValues()

func _on_general_hours_timeout() -> void:
	if Global.NightHour == 5:
		KillTheEntireGame()
	else:
		Global.NightHour += 1
	HandleDynamicAIValues()

func HandleDynamicAudio():
	if Global.BonnieLocation == 12 and Global.BonnieCanJumpscare:
		$Audio/DynamicAmbiance.volume_db = -80.0
	elif Global.ChicaLocation == 12 and Global.ChicaCanJumpscare:
		$Audio/DynamicAmbiance.volume_db = -80.0
	elif Global.BonnieLocation == 12 or Global.ChicaLocation == 12:
		$Audio/DynamicAmbiance.volume_db = -5.0
	elif Global.BonnieLocation in [6, 8] or Global.ChicaLocation == 9:
		$Audio/DynamicAmbiance.volume_db = -15.0
	elif Global.BonnieLocation == 10 or Global.ChicaLocation == 11:
		$Audio/DynamicAmbiance.volume_db = -10.0
	else:
		$Audio/DynamicAmbiance.volume_db = -80.0

func HandlePhoneGuy():
	if Global.Night == 1:
		$Audio/PhoneCall1.play()
	elif Global.Night == 2:
		$Audio/PhoneCall2.play()
	if Global.Night == 3:
		$Audio/PhoneCall3.play()
	elif Global.Night == 4:
		$Audio/PhoneCall4.play()
	elif Global.Night == 5:
		$Audio/PhoneCall5.play()
	elif Global.Night == 5 and Global.isOnNight6:
		pass

func KillOffice():
	var AudioToStop := [
		$Audio/OfficeFan, $Audio/Ambient1, $Audio/DynamicAmbiance, 
		$Audio/Jumpscare, $Audio/LeftLight, $Audio/RightLight, 
		$Timers/JumpscareTimer
	]
	for CurrentAudio in AudioToStop:
		CurrentAudio.stop()
	var NodesToHide := [
		$OfficeFan, $OfficeFanRemaster, $DoorButtons,
		$HUD/Hour, $HUD/HourAM, $HUD/Night, $HUD/AdvancedTime, 
		$HUD/PowerText, $HUD/PowerTextPercentage, $HUD/Power, 
		$HUD/CameraToggleSprite, $HUD/UsageSprite, $HUD/UsageText
	]
	for CurrentNode in NodesToHide:
		CurrentNode.hide()
	$OfficeSprites.play("PowerOut")
	$Audio/PowerOut.play()
	$HUD/Power.text = str(Global.power)
	Global.BonnieAILevel = 0
	if Global.isLDoorOn:
		_on_left_door_pressed()
		$Audio/DoorClose.play()
	if Global.isRDoorOn:
		_on_right_door_pressed()
		$Audio/DoorClose.play()
	if Global.isCameraOn:
		_on_camera_toggle_pressed()
		$Audio/CloseCamera.play()
	$PlushSprites/FreddyPlushie.play("PowerOut")
	$PlushSprites/BonniePlushie.play("PowerOut")
	$PlushSprites/ChicaPlushie.play("PowerOut")
	$PlushSprites/FoxyPlushie.play("PowerOut")
	Global.isPowerOut = true

func KillTheEntireGame():
	var AudioToStop := [
		$Audio/OfficeFan, $Audio/Ambient1, $Audio/DynamicAmbiance, $Audio/Jumpscare,
		$Audio/LeftLight, $Audio/RightLight, $Timers/JumpscareTimer, 
		$Timers/GeneralHours, $OfficeFan, $OfficeFanRemaster, $OfficeSprites
	]
	for CurrentAudio in AudioToStop:
		CurrentAudio.stop()
	$"Audio/6AMSound".play()
	$"HUD/6AMAnimation".play("6AMScreenAnim")
	$"Timers/6AMChangeScene".start()
	await get_tree().create_timer(6.01).timeout
	if Global.isOnNight7:
		Global.BeatNight7 = true
	elif Global.isOnNight6:
		Global.BeatNight6 = true
	elif Global.Night == 5:
		Global.BeatNight5 = true
	elif Global.Night < 5 and not Global.isOnNight6 and not Global.isOnNight7:
		Global.Night += 1
	$"Audio/6AMChildren".play() # I swear to god i'll fucking murder you in your sleep
	Save.save_game()

#TODO: fix whatever the fuck this is i hate it
func EndGameplay() -> void:
	if Global.isOnNight7 == true:
		get_tree().change_scene_to_file("res://scenes/Ending3.tscn")
	elif Global.isOnNight6 == true and Global.BeatNight6 == true:
		get_tree().change_scene_to_file("res://scenes/Ending2.tscn")
	elif Global.BeatNight5 == true:
		get_tree().change_scene_to_file("res://scenes/Ending1.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/NightTransition.tscn") # waltuh te voy a meter la verga por el hocico
