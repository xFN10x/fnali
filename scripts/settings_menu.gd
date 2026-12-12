class_name SettingsMenu
extends VBoxContainer


@export var back_button: Button
@export var apply_button: Button
@export var save_button: Button

@export var settings: Array[Setting]

@export var default_settings: Settings

func load_settings() -> Settings:
	return default_settings;

func get_current_settings() -> Settings:
	var returning = Settings.new()
	for setting in settings:
		returning.settings[setting.optionName] = setting.get_value()
	return returning

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for setting in settings:
		setting.setValue(default_settings.settings[setting.optionName])
		
	apply_button.pressed.connect(func():
		apply_settings(get_current_settings())
		)

func apply_settings(to: Settings):
	var res : Vector2i = to.settings[Settings.SettingName.Resolution]
	DisplayServer.window_set_size(res)
	
	var ui_sounds : bool = to.settings[Settings.SettingName.UISounds]
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("UI"), 0 if ui_sounds else -100000)
	
	var master_vol : int = to.settings[Settings.SettingName.MasterVolume]
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"), master_vol /100.0)
	
