extends Area2D

@onready var timer: Timer = $Timer
@onready var found_sound: AudioStreamPlayer2D = $FoundSound
@onready var sprite_2d: Sprite2D = $Sprite2D


func _on_timer_timeout() -> void:
	sprite_2d.visible = false


func _on_body_entered(body: Node2D) -> void:
	timer.start()
	found_sound.playing = true
	
