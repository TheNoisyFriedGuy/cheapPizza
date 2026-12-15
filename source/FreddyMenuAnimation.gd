extends AnimatedSprite2D

func _ready() -> void:
	rest()

func rest():
	@warning_ignore("narrowing_conversion")
	$TwitchRest.wait_time = randf_range(0.3, 4.0)
	$TwitchRest.start()


func _on_twitch_rest_timeout() -> void:
	frame = randi_range(1,3)
	twitch()

func twitch():
	@warning_ignore("narrowing_conversion")
	$TwitchTime.wait_time = randf_range(0.02, 0.07)
	$TwitchTime.start()


func _on_twitch_time_timeout() -> void:
	frame = 0
	rest()


func _on_fade_timeout() -> void:
	modulate.a = randf_range(0.3, 1.0)
	$"../Static".modulate.a = randf_range(0.4, 0.7)
	$"../Static2".modulate.a = $"../Static".modulate.a
	$"../Static3".modulate.a = $"../Static".modulate.a
