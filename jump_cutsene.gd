extends Area2D

@export var CutStart : float = 0

func _on_body_entered(body: Area2D) -> void:
	pass # Replace with function body.
	print("Cut start")
	get_tree().reload_current_scene()
