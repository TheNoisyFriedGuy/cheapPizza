extends Node2D

var AILevel: int
var MovementInterval: float = 4.96
var TimeCounter: float = 0.0
var DoorTimer: float = 0.0

# local based on camerahandler so don't worry about the order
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
	print("Bonnie Level: ", Global.BonnieAILevel)

func _process(delta):
	AILevel = Global.BonnieAILevel
	TimeCounter += delta
	if TimeCounter >= MovementInterval:
		TimeCounter = 0.0 
		Tick()
	if CurrentLocation == Loc.DOOR and Global.isLDoorOn == false:
		DoorTimer += delta
		if DoorTimer >= 5.0:
			LockDoor()

func Tick():
	if AILevel <= 0: return
	var Roll = randi_range(1, 20)
	print("BMovementOpportunity ", Roll, AILevel)
	if Roll <= AILevel:
		if CurrentLocation == Loc.DOOR:
			ProcessDoor()
		else:
			MoveBonnie()

func MoveBonnie():
	var LastLoc = CurrentLocation 
	var Chance = randf()
	
	match CurrentLocation:
		Loc.STAGE:
			CurrentLocation = Loc.DINING if Chance < 0.7 else Loc.BACKSTAGE
		Loc.DINING:
			CurrentLocation = Loc.LHALL if Chance < 0.7 else Loc.BACKSTAGE
		Loc.BACKSTAGE:
			CurrentLocation = Loc.DINING
		Loc.LHALL:
			CurrentLocation = Loc.SUPPLY_CLOSET if Chance < 0.3 else Loc.LCORNER
			Global.hasBonniePassedLHall = true
		Loc.SUPPLY_CLOSET:
			CurrentLocation = Loc.LCORNER
		Loc.LCORNER:
			if Chance < 0.5:
				CurrentLocation = Loc.DOOR
				Global.isBonnieOnDoor = true
				DoorTimer = 0.0
			else:
				CurrentLocation = Loc.LHALL
	if LastLoc != CurrentLocation:
		InterruptCamera(LastLoc, CurrentLocation)
		UpdateGlobalVariables()

func ProcessDoor():
	if Global.isLDoorOn == true:
		Global.isBonnieOnDoor = false
		CurrentLocation = Loc.DINING
		DoorTimer = 0.0
		UpdateGlobalVariables()
	else:
		LockDoor()
func LockDoor():
	Global.isLDoorLocked = true
	Global.BonnieCanJumpscare = true
	Global.isBonnieOnDoor = false
	Global.isLLightOn = false
	$"../..".HandleLButtonSprites()
	$"../../Audio/LeftLight".stop()
	$"../..".HandleOfficeSprites()

func InterruptCamera(OldL, NewL):
	if Global.isCameraOn:
		if Global.CurrentCamera == OldL or Global.CurrentCamera == NewL:
			Global.CameraInterrupted = true

func UpdateGlobalVariables():
	Global.BonnieLocation = CurrentLocation
