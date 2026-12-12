@abstract
class_name Setting
extends HFlowContainer

@export var optionName: Settings.SettingName
@export var text: Label

@abstract
func get_value() -> Variant
@abstract
func setValue(val) -> void
