extends Camera3D
class_name GameCamera

@export var cameraXCurve: Curve = Curve.new()
const initalRotation := -90


func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	var mousePos = get_viewport().get_mouse_position()
	var xPercent = mousePos.x / get_viewport().get_visible_rect().size.x
	#print("rotate is ", initalRotation - cameraXCurve.sample(xPercent), xPercent)
	rotation_degrees.y = initalRotation - cameraXCurve.sample(xPercent)
	pass
