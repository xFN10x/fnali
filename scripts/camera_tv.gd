@tool
class_name CameraTVActor
extends ClickableActor

@export var tv_texture : Texture2D
@export var tv_brightness : float
@export var cameras : Array[SecurityCamera]
@export var selected_camera := 0
@export var showing = false

@onready var cameraTexture = $SubViewport/SelectedCamera
@onready var staticTexture = $SubViewport/Static

@onready var tvScreenMesh : ArrayMesh = $"Sketchfab_model/Collada visual scene group/tv/Screen/defaultMaterial_003".mesh
@onready var tvScreenMaterial : ShaderMaterial = tvScreenMesh.surface_get_material(0)

func _on_click():
	$AnimationPlayer.play(&"enter")
	
func exit():
	showing = false
	$AnimationPlayer.play(&"exit")
	
func showLastCamera():
	change_camera(selected_camera)
	
func change_camera(cami : int):
	$AnimationPlayer.play(&"switch")
	var cam = cameras[cami]
	var texture = cam.get_viewport().get_texture()
	cameraTexture.texture = texture
	
func _clickable_process():
	
	tvScreenMaterial.set_shader_parameter("tex_frg_1", tv_texture)
	tvScreenMaterial.set_shader_parameter("brightness", tv_brightness)
	
	staticTexture.visible = !showing
	cameraTexture.visible = showing
