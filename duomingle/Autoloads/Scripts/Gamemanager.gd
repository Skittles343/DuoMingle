extends Node


#region variables

var currentScene: Node = null

#region RootHolder vars

var rootHolder: Node
var sceneHolder: Node
var uiHolder: Node
var playerHelper: Node
var Transitionalmanager: Node

#endregion


#endregion


#region functions

func _ready() -> void:
	
	#Getting all of the autoload (not actual autoload) scenes from the root
	rootHolder = get_tree().root.get_node("RootHolder")
	sceneHolder = rootHolder.get_child(0)
	uiHolder = rootHolder.get_child(1)
	playerHelper = rootHolder.get_child(2)
	
	startFirstScene("DefaultUi")
	
func startFirstScene(initialScene: String):
	Scenemanager.changeScene(initialScene, "level")
	await get_tree().create_timer(0.5).timeout
	SignalManager.ShowUi.emit("MainMenu")


func pauseGame( shouldPause: bool = true, uiName: String = ""):
	if shouldPause:
		get_tree().paused = true
		SignalManager.ShowUi.emit(uiName)
	else:
		get_tree().paused = false

func quitGame():
	get_tree().quit()

func _exit_tree() -> void:
	SaveManager.deleteLevelData()

#endregion




	
