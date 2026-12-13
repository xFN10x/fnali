extends ClickableActor

@export var door : Door

func _on_click():
	$AnimationPlayer.play("Cylinder_002Action")
	door.Closed = !door.Closed
