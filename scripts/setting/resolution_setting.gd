extends Setting

@export var input: OptionButton
@export var resolutions := [
	Vector2i(3840,2160),
	Vector2i(2560,1440),
	Vector2i(1920,1080),
	Vector2i(1600,900),
	Vector2i(1280,720),
	Vector2i(960,540),
	Vector2i(640,360),
]

func _ready() -> void:
	for res in resolutions:
		input.add_item("%dx%d" % [res.x, res.y])

func get_value():
	return resolutions[input.selected]
func setValue(val):
	input.selected = resolutions.find(val)
