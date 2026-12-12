extends Setting

@export var input: OptionButton

func get_value():
	return input.selected
func setValue(val):
	input.selected = val
