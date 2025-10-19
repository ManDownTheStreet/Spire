extends Node2D
@export var JumpMode : float = 0
@export var CutWork : float = 0

@export var Dialog : PackedScene 

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		
		while true:
			var Crash : float = 0
		
