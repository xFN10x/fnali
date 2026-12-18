extends Camera3D
class_name GameCamera

@export var cameraXCurve: Curve = Curve.new()
@export var cameraControl := 1.0
const initalRotation := -90
@export var cameraBaseRotation := -90


func _ready() -> void:
	pass # Replace with function body.


func _process(_delta: float) -> void:
	var mousePos = get_viewport().get_mouse_position()
	var xPercent = mousePos.x / get_viewport().get_visible_rect().size.x
	rotation_degrees.y = cameraBaseRotation - (cameraXCurve.sample(xPercent) * cameraControl )
