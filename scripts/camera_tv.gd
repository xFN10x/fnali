@tool
class_name CameraTVActor
extends ClickableActor

@export var tv_texture : Texture2D

func _on_click():
	pass
	
func _clickable_process():
	$"Sketchfab_model/Collada visual scene group/tv/Screen/defaultMaterial_003"
