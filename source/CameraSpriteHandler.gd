extends Node2D

const CAMERA_DATA := {
	1: ["Stage", "KEY_SHOWSTAGE", "Stage"],
	2: ["Dining", "KEY_DINING", "Dining"],
	3: ["Backstage", "KEY_BACKS", "Backstage"],
	4: ["Restrooms", "KEY_REST", "Restroom"],
	5: ["Cove", "KEY_COVE", "Cove"],
	6: ["Supply", "KEY_CLOSET", "Supply"],
	7: ["Kitchen", "KEY_KITCHEN", "Kitchen"],
	8: ["LHall", "KEY_LHALL", "LHall"],
	9: ["RHall", "KEY_RHALL", "RHall"],
	10: ["LCorner", "KEY_LCORNER", "LCorner"],
	11: ["RCorner", "KEY_RCORNER", "RCorner"]
}

var is_backstage_rare: bool = false

func _ready() -> void:
	randomize()
	handle_camera_button_sprites()
	handle_camera_text()

func _process(_delta: float) -> void:
	handle_camera_sprites()
	if Global.CameraInterrupted == true:
		Interrupt()

func handle_camera_sprites() -> void:
	var current_cam: int = Global.CurrentCamera
	if not CAMERA_DATA.has(current_cam): return
	var sprite_name: String = CAMERA_DATA[current_cam][0]
	if current_cam == 1:
		if Global.ChicaLocation != 1 and Global.BonnieLocation != 1 and Global.FreddyLocation != 1:
			sprite_name = "StageNobody"
		elif Global.ChicaLocation != 1 and Global.BonnieLocation != 1:
			sprite_name = "StageBonnieAndChica"
		elif Global.ChicaLocation != 1:
			sprite_name = "StageChica"
		elif Global.BonnieLocation != 1:
			sprite_name = "StageBonnie"
		else:
			sprite_name = "Stage"
	elif current_cam == 5:
		match Global.FoxyState:
			0: sprite_name = "Cove"
			1: sprite_name = "CoveFoxyPeeking"
			2: sprite_name = "CoveFoxyAlmost"
			3: sprite_name = "CoveFoxyOut"
			_: sprite_name = "Cove"
	elif current_cam == 8 and Global.FoxyState == 3:
		sprite_name = "LHallFoxy"
	elif current_cam == 7:
		sprite_name = "Kitchen" # Dude
		$CameraDisabledText.show()
	else:
		if Global.ChicaLocation == current_cam:
			sprite_name = sprite_name + "Chica"
		elif Global.BonnieLocation == current_cam:
			if current_cam == 3:
				sprite_name = "BackstageBonnieRare" if is_backstage_rare else "BackstageBonnie"
			else:
				sprite_name = sprite_name + "Bonnie"
		elif Global.FreddyLocation == current_cam:
			sprite_name = sprite_name + "Freddy"
		elif current_cam == 8 and Global.hasBonniePassedLHall == true:
			$CameraSprites.play("LHallFlickering")
			return
	$CameraSprites.play(sprite_name)

func change_camera(camera_id: int) -> void:
	var previous_camera: int = Global.CurrentCamera
	
	Global.CurrentCamera = camera_id
	if camera_id == 3 and previous_camera != 3:
		is_backstage_rare = (randi_range(1, 10) == 1)
		
	$Static2.play("default")
	$Bleep.play()
	handle_camera_text()
	handle_camera_button_sprites()

func handle_camera_text() -> void:
	var current_cam: int = Global.CurrentCamera
	if CAMERA_DATA.has(current_cam):
		$CurrentCameraText.text = CAMERA_DATA[current_cam][1]
	if current_cam == 7:
		$CameraDisabledText.show()
	else:
		$CameraDisabledText.hide()

func handle_camera_button_sprites() -> void:
	var current_cam: int = Global.CurrentCamera
	for cam_id in CAMERA_DATA:
		var button_node_name: String = CAMERA_DATA[cam_id][2]
		var button_node = $CameraButtonSprites.get_node(button_node_name)
		if cam_id == current_cam:
			button_node.play("default")
		else:
			button_node.play("notselected")

#FIXED: updated and remade whatever the fuck was that old changing camera logic
func _on_stage_pressed() -> void: change_camera(1)
func _on_dining_pressed() -> void: change_camera(2)
func _on_backstage_pressed() -> void: change_camera(3)
func _on_restroom_pressed() -> void: change_camera(4)
func _on_cove_pressed() -> void: change_camera(5)
func _on_supply_pressed() -> void: change_camera(6)
func _on_kitchen_pressed() -> void: change_camera(7)
func _on_l_hall_pressed() -> void: change_camera(8)
func _on_r_hall_pressed() -> void: change_camera(9)
func _on_l_corner_pressed() -> void: change_camera(10)
func _on_r_corner_pressed() -> void: change_camera(11)

func Interrupt():
	Global.CameraInterrupted = false
	$Static2.play()
	$TempBlackout.show()
	
	var random_garble = randi_range(1, 3)
	var garble_node = get_node_or_null("Garble" + str(random_garble))
	if garble_node:
		get_node("Garble" + str(random_garble)).play()
	else:
		$Garble1.play()
		
	$Cooldown.start()

func _on_cooldown_timeout() -> void:
	$TempBlackout.hide()


func _on_static_fade_timeout() -> void:
	$Static.modulate.a = randf_range(0.3, 0.5)
