extends Area2D

@onready var timer: Timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	print("You died!")
	body.get_node('Death_sound').playing = true
	Engine.time_scale = 0.5		# slow-mo effect on dying
	body.take_damage()
	timer.start()

func _on_timer_timeout() -> void:
	Engine.time_scale = 1		# Reset to default the timescale of the game after dying
	get_tree().reload_current_scene()
