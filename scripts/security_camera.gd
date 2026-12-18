class_name SecurityCamera
extends Camera3D

@export var cam_name : StringName
@export var animation : AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation.play(&"turn")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
