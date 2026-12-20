extends Node2D


@onready
var animations_node: AnimationPlayer = $TitleScreenAnimations
var skip_to := 4.8
var skip_to_timer := 0.0

@export
var start_button : Button
@export
var settings_button : Button
@export
var end_button : Button

@export var settings_menu : SettingsMenu

@export
var menus : Array[Menu]

var current_menu := "Title"
var _last_menu := ""

func load_game():
	get_tree().change_scene_to_file("res://scenes/night.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animations_node.play("intro")
	start_button.pressed.connect(func(): 
		$Music.stop()
		animations_node.play("start")
	)
	
	end_button.pressed.connect(func(): 
		get_tree().quit()
	)
	
	settings_button.pressed.connect(func(): 
		current_menu = "Settings"
	)
	
	settings_menu.back_button.pressed.connect(func(): 
		current_menu = "Title"
	)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	skip_to_timer += delta;
	if (_last_menu != current_menu):
		for k in menus:
			if k.menu_name == current_menu:
				k.visible = true
				k.default_ui.grab_focus(true)
			else:
				k.visible = false
				
	# make some things
	_last_menu = current_menu
	if (Input.is_action_just_pressed("in_skipintro") and not skip_to_timer >= skip_to):
		skip_to_timer = skip_to
		animations_node.seek(skip_to)
	
	
