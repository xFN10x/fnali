extends Setting

@export var input: CheckButton

func get_value() -> Variant:
	return input.button_pressed
	
func setValue(val) -> void:
	input.button_pressed = val
