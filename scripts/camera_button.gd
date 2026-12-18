extends Button

@export var cameras : CameraTVActor
@export var camera := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(func():
		cameras.change_camera(camera)
	)
