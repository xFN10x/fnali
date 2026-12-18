class_name GameHandler
extends Node3D

@export var time := 0
@export var camera : GameCamera

static var instance : GameHandler


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	instance = self


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
