extends Node
#region Gameplay Variables
var isLLightOn: bool = false
var isLDoorOn: bool = false
var isLDoorLocked: bool = false
var RareScreen = 1
var isRLightOn: bool = false
var isRDoorOn: bool = false
var isRDoorLocked: bool = false
var CurrentCamera = 1
var isCameraOn: bool = false
var power = 99
var usage = 1
var CameraInterrupted: bool = false
var NightHour = 12
var Night = 1
var isPowerOut: bool = false
var BeatNight5: bool = false
var BeatNight6: bool = false
var BeatNight7: bool = false
var isOnNight6: bool = false
var isOnNight7: bool = false
var canUseFakeMouse: bool = false
#endregion Gameplay Variables

#region Bonnie Variables
var BonnieAILevel = 0
var BonnieLocation = 0
var BonnieCanJumpscare: bool = false
var hasBonniePassedLHall: bool = false
var isBonnieOnDoor: bool = false
#endregion Bonnie Variables

#region Chica Variables
var ChicaAILevel = 0
var ChicaLocation = 0
var ChicaCanJumpscare: bool = false
var isChicaOnDoor: bool = false
#endregion Chica Variables

#region Freddy Variables
var FreddyAILevel = 0
var FreddyLocation = 0
var FreddyCanJumpscare: bool = false
var FreddyPowerOutState = 0
#endregion Freddy Variables

#region Foxy Variables
var FoxyAILevel = 0
var FoxyState = 0
#endregion Foxy Variables

#region Debug Info
var DynamicAudioDisplayText = 0
#endregion Debug Info

func ResetAnimatronics():
	BonnieAILevel = 3
	BonnieLocation = 1
	BonnieCanJumpscare = false
	hasBonniePassedLHall = false
	isBonnieOnDoor = false
	ChicaAILevel = 3
	ChicaLocation = 1
	ChicaCanJumpscare = false
	isChicaOnDoor = false
	FreddyAILevel = 1
	FreddyLocation = 1
	FreddyCanJumpscare = false
	FreddyPowerOutState = 0
	FoxyAILevel = 1
	FoxyState = 0

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("PauseGame"):
		OS.alert("Application Paused", "Paused")
	if Input.is_action_just_pressed("Escape"):
		get_tree().quit()
