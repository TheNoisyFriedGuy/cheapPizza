extends Node2D

var AILevel: int
var MovementInterval: float = 5.01
var TimeCounter: float = 0.0

enum State {
	COVE_IN = 0,
	COVE_PEEKING = 1,
	COVE_READY = 2,
	ATTACK_RUNNING = 3
}
var CurrentState = State.COVE_IN

var AttackTimer: float = 0.0
var IsFoxyRunning: bool = false
var HasCheckedHall: bool = false
var DoorHits: int = 0

func _ready() -> void:
	randomize()
	UpdateGlobalVariables()
	print("Foxy Level: ", Global.FoxyAILevel)

func _process(delta: float) -> void:
	AILevel = Global.FoxyAILevel
	if IsFoxyRunning:
		ProcessAttackLogic(delta)
		return
	if Global.isCameraOn:
		return
	else:
		TimeCounter += delta
		if TimeCounter >= MovementInterval:
			TimeCounter = 0.0
			_on_movement_tick()

func _on_movement_tick() -> void:
	if AILevel <= 0: return
	var Roll = randi_range(1, 20)
	if Roll <= AILevel:
		UpdateFoxyState()

func UpdateFoxyState() -> void:
	match CurrentState:
		State.COVE_IN:
			CurrentState = State.COVE_PEEKING
		State.COVE_PEEKING:
			CurrentState = State.COVE_READY
		State.COVE_READY:
			CurrentState = State.ATTACK_RUNNING
			TriggerFoxyRun()
	UpdateGlobalVariables()

func TriggerFoxyRun() -> void:
	IsFoxyRunning = true
	HasCheckedHall = false
	AttackTimer = 25.0
	if Global.isCameraOn and Global.CurrentCamera == 5:
		Global.CameraInterrupted = true

func ProcessAttackLogic(delta: float) -> void:
	if not HasCheckedHall and Global.isCameraOn and Global.CurrentCamera == 8:
		HasCheckedHall = true
		AttackTimer = 1.7
		$FoxyRunSound.play()
	AttackTimer -= delta
	if AttackTimer <= 0.0:
		if Global.isLDoorOn == true:
			DrainPower()
			ResetFoxyToCove()
		else:
			IsFoxyRunning = false
			$"../..".FoxyJumpscare()

func DrainPower() -> void:
	DoorHits += 1
	var PowerLoss: int = 1
	if DoorHits == 1:
		PowerLoss = 1
	elif DoorHits == 2:
		PowerLoss = 7
	else:
		PowerLoss = 10
	Global.power -= PowerLoss # no es tan malo a diferencia de CIERTA otra persona que no usa arrays
	$DoorHit.play() # chupame los huevos

func ResetFoxyToCove() -> void:
	IsFoxyRunning = false
	HasCheckedHall = false
	TimeCounter = 0.0
	CurrentState = State.COVE_IN
	UpdateGlobalVariables()

func UpdateGlobalVariables() -> void:
	Global.FoxyState = CurrentState
