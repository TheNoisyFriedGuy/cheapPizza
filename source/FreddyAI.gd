extends Node2D

var AiLevel: int
var MovementInterval: float = 3.02
var TimeCounter: float = 0.0
var IsAtCorner: bool = false

enum Loc {
	STAGE = 1,
	DINING = 2,
	BACKSTAGE = 3,
	RESTROOMS = 4,
	PIRATE_COVE = 5,
	SUPPLY_CLOSET = 6,
	KITCHEN = 7,
	LHALL = 8,
	RHALL = 9,
	LCORNER = 10,
	RCORNER = 11
}

var CurrentLocation = Loc.STAGE

func _ready():
	randomize()
	UpdateGlobalVariables()
	print("Freddy Level: ", Global.FreddyAILevel)

func _process(delta):
	AiLevel = Global.FreddyAILevel
	if IsAtCorner:
		return
	var IsBeingWatched: bool = Global.CurrentCamera == CurrentLocation
	if IsBeingWatched and CurrentLocation != Loc.RCORNER:
		return
	else:
		TimeCounter += delta
		if TimeCounter >= MovementInterval:
			TimeCounter = 0.0
			_on_movement_tick()

func _on_movement_tick():
	if AiLevel <= 0: return 
	if CurrentLocation == Loc.STAGE:
		var IsStageClear: bool = (Global.BonnieLocation != 1) and (Global.ChicaLocation != 1)
		if not IsStageClear:
			return
	if CurrentLocation == Loc.RCORNER and Global.isCameraOn and Global.CurrentCamera == 11:
		return
		
	var Roll = randi_range(1, 20)
	if Roll <= AiLevel:
		MoveFreddy()
		PlayRandomLaugh()

func MoveFreddy():
	var LastLoc = CurrentLocation
	match CurrentLocation:
		Loc.STAGE:
			CurrentLocation = Loc.DINING
		Loc.DINING:
			CurrentLocation = Loc.RESTROOMS
		Loc.RESTROOMS:
			CurrentLocation = Loc.KITCHEN
		Loc.KITCHEN:
			CurrentLocation = Loc.RHALL
		Loc.RHALL:
			CurrentLocation = Loc.RCORNER
		Loc.RCORNER:
			ProcessDoor()
			return
	if LastLoc != CurrentLocation:
		InterruptCamera(LastLoc, CurrentLocation)
		UpdateGlobalVariables()

func PlayRandomLaugh():
	var Laughs := [$Laugh1, $Laugh2, $Laugh3]
	var ChosenLaugh = Laughs[randi() % Laughs.size()]
	var TargetVolume: float = -80.0
	match CurrentLocation:
		Loc.DINING:    TargetVolume = -10.0
		Loc.RESTROOMS: TargetVolume = -8.0
		Loc.KITCHEN:   TargetVolume = -6.0
		Loc.RHALL:     TargetVolume = -4.0
		Loc.RCORNER:   TargetVolume = -2.0
		# finally some mental peace
	ChosenLaugh.volume_db = TargetVolume # you simply fucking hate me don't you
	ChosenLaugh.play() # yeah we all pretty much hate you certii
	$FreddyRun.play()

func ProcessDoor():
	if Global.isRDoorOn == true:
		RetreatToHall()
	else:
		TriggerInsideOfficePhase()

func TriggerInsideOfficePhase():
	IsAtCorner = true
	Global.FreddyCanJumpscare = true 
	if Global.isCameraOn and Global.CurrentCamera == 11:
		Global.CameraInterrupted = true
	$FreddyJumpscareTimer.start()

func InterruptCamera(OldL, NewL):
	if Global.isCameraOn:
		if Global.CurrentCamera == OldL or Global.CurrentCamera == NewL:
			Global.CameraInterrupted = true

func UpdateGlobalVariables():
	Global.FreddyLocation = CurrentLocation

func RetreatToHall():
	IsAtCorner = false
	CurrentLocation = Loc.RHALL
	UpdateGlobalVariables()
