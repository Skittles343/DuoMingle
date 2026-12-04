class_name Liquids
extends Area2D

@export var liquidName: String
@export var idName: int

func _ready() -> void:
	body_entered.connect(playerHasEntered)

func  playerHasEntered(player: Node):
	if player.has_method("handleDeath"):
		player.handleDeath()


	
