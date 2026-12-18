class_name ClickableActor
extends Node3D

@export var touchbox : CollisionObject3D

@export var hover_sound : AudioStream = preload("res://sfx/clickable_hover.wav")

@onready
var hover_sound_player := AudioStreamPlayer.new()

@export 
var click_sound_player := AudioStreamPlayer3D.new()

@export 
var delay_seconds := 1.0
var _cooldown := 0.0

var _mouse_on = false;
var _can_be_clicked = true;

func _on_click():
	pass

func clicked():
	if click_sound_player:
		click_sound_player.play()
	_on_click()

func _ready() -> void:
	hover_sound_player.stream = hover_sound
	hover_sound_player.bus = &"UI"
	add_child(hover_sound_player)
	
	touchbox.input_ray_pickable = true
	
	touchbox.mouse_entered.connect(func():
		if not _can_be_clicked: return
		hover_sound_player.play()
		_mouse_on = true;
		)
	touchbox.mouse_exited.connect(func():
		if not _can_be_clicked: return
		_mouse_on = false;
		)

func _clickable_process():
	pass

func _process(delta: float) -> void:
	if not Engine.is_editor_hint():
		if not _cooldown <= 0:
			_cooldown -= delta 
		if Input.is_action_just_pressed("in_click_clickable") and _mouse_on and _cooldown <= 0 and _can_be_clicked:
			clicked()
			_cooldown = delay_seconds
	_clickable_process()
