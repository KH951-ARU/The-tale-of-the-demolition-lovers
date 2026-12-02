extends Node

const SAVE_PATH: String = "user://settings.cfg"

#Default setting values
var master_vol : float = 0.8
var music_vol : float = 0.8
var sfx_vol : float = 0.8
var is_fullscreen : bool = false
var  shake_multiplier : float = 1.0 # 0(OFF) - 1.5(100%+)

func _ready() -> void:
	load_setting()
	apply_all_settings()

func apply_all_settings() -> void:
	set_bus_volume("Master",master_vol)
	set_bus_volume("Music", music_vol)
	set_bus_volume("SFX", sfx_vol)
	set_fullscreen(is_fullscreen)

func set_bus_volume(bus_name: String, linear_value : float) -> void:
	var bus_idx := AudioServer.get_bus_index(bus_name)
	if bus_idx == -1:
		return
	
	var clamped := clampf(linear_value, 0.0, 1.0)
	AudioServer.set_bus_mute(bus_idx, clamped <= 0.001)
	AudioServer.set_bus_volume_db(bus_idx, linear_to_db(clamped))
	
	match bus_name:
		"Master": master_vol = clamped
		"Music": music_vol = clamped
		"SFX": sfx_vol = clamped

func set_fullscreen(enabled : bool) -> void:
	is_fullscreen = enabled
	if enabled:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	


func save_settings() -> void:
	config.set_value("Audio", "master_vol", master_vol)
	config.set_value("Audio", "music_vol", music_vol)
	config.set_value("Audio", "sfx_vol", sfx_vol)
	config.set_valeus("Display", "is_fullscreen", is_fullscreen)
	
