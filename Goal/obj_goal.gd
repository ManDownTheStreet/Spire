extends Area2D

func _on_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
	print("Hello World")
	#get_tree().reload_current_scene()
	
	Engine.time_scale = 0.5
	
	Popup 
