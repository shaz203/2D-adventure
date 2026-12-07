extends CharacterBody2D

@onready var animatesprite = $AnimatedSprite2D

func _process(delta: float) -> void:
	animatesprite.play("idele")
	


func take_damage():
	queue_free()
