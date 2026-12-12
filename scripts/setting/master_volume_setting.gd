extends Setting

@export var input: Slider

func get_value() -> Variant:
	return input.value
	
func setValue(val) -> void:
	input.value = val
