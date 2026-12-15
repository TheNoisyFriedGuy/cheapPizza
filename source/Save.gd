extends Node
const SAVE_PATH = "user://freddy"
# CSDK SAVE DATA SCRIPT
# DO NOT FUCKING LEAK PLEASE

func save_game():
	var config = ConfigFile.new()
	config.set_value("freddy", "level", Global.Night)
	config.set_value("freddy", "beatgame", Global.BeatNight5)
	config.set_value("freddy", "beat7", Global.BeatNight7)
	config.set_value("freddy", "beat6", Global.BeatNight6)
	config.set_value("config", "spriteset", Config.RemasterSprites)
	config.set_value("config", "chronometer", Config.ShowAdvancedTime)
	config.set_value("config", "perspective", Config.isPerspectiveOn)
	config.set_value("config", "cheats", Config.Cheats)
	config.set_value("config", "aspectratio", Config.AspectRatio)
	config.set_value("config", "window", Config.WindowMode)
	config.set_value("config", "lang", Config.Language)
	config.set_value("plushies", "freddy", Config.FreddyPlush)
	config.set_value("plushies", "bonnie", Config.BonniePlush)
	config.set_value("plushies", "chica", Config.ChicaPlush)
	config.set_value("plushies", "foxy", Config.FoxyPlush)
	var err = config.save(SAVE_PATH)
	if err != OK:
		print("error: ", err)
	else:
		print("SaveSuccess")

func load_game():
	var config = ConfigFile.new()
	var err = config.load(SAVE_PATH)
	if err != OK:
		Global.Night = 1
		Global.BeatNight5 = 0
		Global.BeatNight6 = 0
		Global.BeatNight7 = 0
		Config.RemasterSprites = 0
		Config.ShowAdvancedTime = 0
		Config.isPerspectiveOn = 0
		Config.Cheats = 0
		Config.FreddyPlush = 0
		Config.BonniePlush = 0
		Config.ChicaPlush = 0
		Config.FoxyPlush = 0
		Config.AspectRatio = 0
		Config.WindowMode = 1
		Config.Language = 0
		return
	Global.Night = config.get_value("freddy", "level", 1)
	Global.BeatNight5 = config.get_value("freddy", "beatgame", 1)
	Global.BeatNight7 = config.get_value("freddy", "beat7", 1)
	Global.BeatNight6 = config.get_value("freddy", "beat6", 1)
	Config.RemasterSprites = config.get_value("config", "spriteset", 1)
	Config.ShowAdvancedTime = config.get_value("config", "chronometer", 1)
	Config.isPerspectiveOn = config.get_value("config", "perspective", 1)
	Config.Cheats = config.get_value("config", "cheats", 1)
	Config.FreddyPlush = config.get_value("plushies", "freddy", 1)
	Config.BonniePlush = config.get_value("plushies", "bonnie", 1)
	Config.ChicaPlush = config.get_value("plushies", "chica", 1)
	Config.FoxyPlush = config.get_value("plushies", "foxy", 1)
	Config.AspectRatio = config.get_value("config", "aspectratio", 1)
	Config.WindowMode = config.get_value("config", "window", 1)
	Config.Language = config.get_value("config", "lang", 1)
