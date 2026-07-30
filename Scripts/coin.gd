extends Area2D

@onready var game_manager: Node = %GameManager	# % beacuse it's a unique node. We have it to unique bc 
												# it's bad practice to reference a node that is at an 
												# higher or equal level than the node we're referencing it from.
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	game_manager.add_point()
	animation_player.play("pickup")
