extends Area2D

@onready var fakewall: Area2D = $"."
@onready var wall_found_sound: AudioStreamPlayer2D = $WallFoundSound

var found = false

func _on_body_entered(_body: Node2D) -> void:
	if not found:
		print('You found a fake wall!')
		wall_found_sound.playing = true
		fakewall.visible = false
		found = true
	
	
