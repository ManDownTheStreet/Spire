extends Area2D

@export var ZipActive : bool = false
@export var InZip : bool = false
@export var ZipUseable : bool = true

func _on_body_entered(body: Node2D) -> void:

#Entering Zipper

	if body.name == "Player" && ZipActive == false && ZipUseable == true:
		ZipActive = true
		InZip = true
		print("ZIPPIN")

#Exiting Zipper System

	if body.name == "Player" && ZipActive == true && InZip == true :
		ZipActive = false
		print("Barn doors closed")
		ZipUseable = false

#Exiting Zipper

func _on_body_left(body: Node2D) -> void:
		if body.name == "Player" == false && ZipActive == true && InZip == true:
			InZip = false
			print("Barn doors open")
			ZipUseable = true
