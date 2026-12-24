class_name  PlayerSelectionLevel
extends Node2D

#Later -- I need to add a barrier so the players can't jump off

@onready var checkPointHelper: CheckPointHelper = $CheckPointHelper

func _ready() -> void:
	Gamemanager.playerHelper.appendScene(name, "level", "uid://cw52j2tumjfha")
	SoundManager.playMusic("LevelMusic")
	checkPointHelper.makeThePoints()







	
