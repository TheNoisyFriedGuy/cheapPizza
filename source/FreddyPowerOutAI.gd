extends Node2D

var PowerOutTimeCounter: float = 0.0
var PowerOutTickInterval: float = 5.0
var ForceStateTimeCounter: float = 0.0

func _ready() -> void:
	randomize()
#TODO: please rewrite this logic i want to kill myself after programming this
func _process(delta: float) -> void:
	if Global.isPowerOut == true:
		PowerOutTimeCounter += delta
		ForceStateTimeCounter += delta
		if PowerOutTimeCounter >= PowerOutTickInterval:
			PowerOutTimeCounter = 0.0
			PowerOutChance()
		if ForceStateTimeCounter >= 30.0:
			ForceStateTimeCounter = 0.0
			Global.FreddyPowerOutState += 1
			HandlePowerOutStates()
		Global.FoxyAILevel = 0
		Global.BonnieAILevel = 0
		Global.ChicaAILevel = 0
		Global.FreddyAILevel = 0
		Global.FoxyState = 0

func PowerOutChance() -> void:
	var Roll: int = randi_range(1, 5)
	print("roll: ", Roll)
	
	if Global.FreddyPowerOutState == 0 or Global.FreddyPowerOutState == 2:
		$"../../Audio/Steps".play()
		
	if Roll == 1:
		Global.FreddyPowerOutState += 1
		ForceStateTimeCounter = 0.0
		HandlePowerOutStates()

func HandlePowerOutStates() -> void:
	match Global.FreddyPowerOutState:
		1:
			$"../../Audio/MusicBox".play()
			$"../../OfficeSprites".play("PowerOutFreddy")
		2:
			$"../../Audio/MusicBox".stop()
			$"../../OfficeSprites".play("LightFlicker")
			PowerOutTickInterval = 2.0
			$"../../Audio/OfficeFan".play()
			await get_tree().create_timer(1.0).timeout
			$"../../Audio/OfficeFan".stop()
		3:
			get_tree().change_scene_to_file("res://scenes/FreddyPowerOutJumpscare.tscn")
