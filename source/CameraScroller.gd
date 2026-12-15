extends Camera2D
# script by speedtv
# hopefully we do one by ourselves one day if chemical isn't a fucking retard
var screenWidth = ProjectSettings.get_setting("display/window/size/viewport_width")
 
@export var scrollArea : int
@export var scrollSpeed : float
@export var scrollDivisions : int
@export var officeSprite : Sprite2D
 
var officeWidth : int
var distance : float
var divisionSize : float
var speedMultiplier : float
 
func _ready() -> void:
	if scrollDivisions == 0:
		scrollDivisions = 1
	divisionSize = scrollArea / scrollDivisions
	if officeSprite:
		officeWidth = officeSprite.texture.get_width()
		position.x = (officeWidth - screenWidth) / 2
func _process(delta : float) -> void:
	var move_direction = 0.0
	if Input.is_action_pressed("scrollL"):
		move_direction = -1.0
		speedMultiplier = 1.0
	elif Input.is_action_pressed("scrollR"):
		move_direction = 1.0
		speedMultiplier = 1.0
	else:
		if get_local_mouse_position().x < scrollArea:
			distance = scrollArea - get_local_mouse_position().x
			getSpeedMultiplier()
			move_direction = -1.0
		elif get_local_mouse_position().x > screenWidth - scrollArea:
			distance = get_local_mouse_position().x - (screenWidth - scrollArea)
			getSpeedMultiplier()
			move_direction = 1.0
	if move_direction != 0.0:
		position.x += move_direction * (scrollSpeed * speedMultiplier) * delta
	if officeSprite:
		if position.x < officeSprite.position.x:
			position.x = officeSprite.position.x
		if position.x + screenWidth > officeWidth:
			position.x = officeWidth - screenWidth
 
func getSpeedMultiplier() -> void:
	speedMultiplier = clamp(floor(distance / divisionSize) + 1, 1, scrollDivisions)
	speedMultiplier /= scrollDivisions
