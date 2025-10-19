extends Area2D

@export var JumpMode : float = 0
@export var CutWork : float = 0

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player" && CutWork == 0:
		print("Sock gained omnipotence ")
		Engine.time_scale = 0.01
		JumpMode = 1
