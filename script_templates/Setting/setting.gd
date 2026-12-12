# meta-name: Basic UI Setting
# meta-description: A Setting UI element with basic code.
# meta-default: true
# meta-space-indent: 4
extends Setting

@export var input: Variant

func get_value():
	return input.value
func setValue(val):
	input.value = val
