extends Label

var time: float = 0.0

func _process(delta: float) -> void:
	time += delta
	var minutes: int = int(time) / 60
	var seconds: int = int(time) % 60
	var ms: int = int(fmod(time, 1.0) * 100)
	text = "%02d:%02d:%02d" % [minutes, seconds, ms] # whoever did this kill yourself
