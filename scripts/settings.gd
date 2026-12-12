class_name Settings
extends Resource

enum SettingName
{
	Resolution,
	PostProcessing,
	MasterVolume,
	UISounds,
}

@export var settings: Dictionary[SettingName, Variant]
