@icon("uid://bfqtrkh5hrfye")
extends Node2D
@onready var checkPointHelper: CheckPointHelper = $CheckPointHelper

func _ready() -> void:
	Gamemanager.playerHelper.appendScene(name, "level", "uid://b1lyeg2nv5f15")
	SoundManager.playMusic("LevelMusic")
	checkPointHelper.makeThePoints()

func _exit_tree() -> void:
	SaveManager.saveLevelData(name, checkPointHelper.checkPointId)

#Todo -- I should make a level manager to hold all of the level functions


	
