class_name  PlayerSelectionLevel
extends Node2D

@onready var checkPointHelper: CheckPointHelper = $CheckPointHelper

func _ready() -> void:
	Gamemanager.playerHelper.appendScene(name, "level", "uid://cw52j2tumjfha")
	SoundManager.playMusic("LevelMusic")
	checkPointHelper.makeThePoints()







	
