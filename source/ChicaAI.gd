extends Node2D

var AILevel: int
var MovementInterval: float = 4.97
var TimeCounter: float = 0.0
var DoorTimer: float = 0.0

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
	RCORNER = 11,
	DOOR = 12
}

var CurrentLocation = Loc.STAGE

func _ready():
	randomize()
	UpdateGlobalVariables()
	print("Chica Level: ", Global.ChicaAILevel)

func _process(delta):
	AILevel = Global.ChicaAILevel
	TimeCounter += delta
	if TimeCounter >= MovementInterval:
		TimeCounter = 0.0 
		Tick()
	if CurrentLocation == Loc.DOOR and Global.isRDoorOn == false:
		DoorTimer += delta
		if DoorTimer >= 5.0:
			LockDoor()

func Tick():
	if AILevel <= 0: return 
	
	var Roll = randi_range(1, 20)
	print("CMovementOpportunity ", Roll, AILevel)
	
	if Roll <= AILevel:
		if CurrentLocation == Loc.DOOR:
			ProcessDoor()
		else:
			MoveChica()

func MoveChica():
	var LastLoc = CurrentLocation 
	var Chance = randf()
	
	match CurrentLocation:
		Loc.STAGE:
			CurrentLocation = Loc.DINING
		Loc.DINING:
			CurrentLocation = Loc.KITCHEN if Chance < 0.7 else Loc.RESTROOMS
		Loc.RESTROOMS:
			CurrentLocation = Loc.RHALL if Chance < 0.7 else Loc.KITCHEN
		Loc.KITCHEN:
			CurrentLocation = Loc.RHALL if Chance < 0.7 else Loc.RESTROOMS
		Loc.RHALL:
			CurrentLocation = Loc.RCORNER
		Loc.RCORNER:
			if Chance < 0.5:
				CurrentLocation = Loc.DOOR
				Global.isChicaOnDoor = true
				DoorTimer = 0.0
			else:
				CurrentLocation = Loc.RHALL
	if LastLoc != CurrentLocation:
		InterruptCamera(LastLoc, CurrentLocation)
		UpdateGlobalVariables()

func ProcessDoor():
	if Global.isRDoorOn == true:
		Global.isChicaOnDoor = false
		CurrentLocation = Loc.DINING
		DoorTimer = 0.0
		UpdateGlobalVariables()
	else:
		LockDoor()

func LockDoor():
	Global.isRDoorLocked = true
	Global.ChicaCanJumpscare = true
	Global.isChicaOnDoor = false
	Global.isRLightOn = false
	$"../..".HandleRButtonSprites()
	$"../../Audio/RightLight".stop()
	$"../..".HandleOfficeSprites()

func InterruptCamera(OldL, NewL):
	if Global.isCameraOn:
		if Global.CurrentCamera == OldL or Global.CurrentCamera == NewL:
			Global.CameraInterrupted = true

func UpdateGlobalVariables():
	Global.ChicaLocation = CurrentLocation
