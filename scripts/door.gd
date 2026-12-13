@tool
class_name Door
extends Node3D

@export var ActiveInEditor := false
@export var Closed := false

@export var DustParticles : GPUParticles3D
@export var CloseSound : AudioStreamPlayer3D
@export var DustPlayed := false

@export var doorEndY := 1.255
@export var doorStartY := 3.361

@export var doorYCurve : Curve
@export var doorCloseSpeed := .5

var _last_amt : float;
@export
var _close_amt : float;
func _process(delta: float) -> void:
	if (Engine.is_editor_hint() && !ActiveInEditor): return;
	
	_close_amt += (doorCloseSpeed if Closed else -doorCloseSpeed) * delta;
	_close_amt = clampf(_close_amt, 0, 1)
	if (_last_amt != _close_amt): 
		DustPlayed = false;
	_last_amt = _close_amt
	position.y = lerpf(doorStartY, doorEndY, doorYCurve.sample(_close_amt))
	#print("door close amt is ", _close_amt, ", y is ", doorYCurve.sample(_close_amt))
	if (!DustPlayed and _close_amt == 1):
		DustParticles.restart()
		CloseSound.play()
		DustPlayed = true
	pass
