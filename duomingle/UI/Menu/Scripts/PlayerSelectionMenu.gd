class_name PlayerSelectionMenu
extends Control


@export var playerPanel: PackedScene
@export var gridContainer: GridContainer
var filePath: String = "res://Important Systems/Resources/PlayerSelectionData/"
var currentId: int


func _ready() -> void:
	currentId = 1
	SignalManager.PlayerPanelPressed.connect(spawnPlayer)
	spawnPanel()

func spawnPanel():
	for playerRes in DirAccess.get_files_at(filePath):
		var instantiatedPanel = playerPanel.instantiate()
		gridContainer.add_child(instantiatedPanel)
		var loadedPlayerRes = ResourceLoader.load(filePath + playerRes)
		instantiatedPanel.receiveData(loadedPlayerRes)

func spawnPlayer(playerName: PlayerSelectionData):
	var oldPlayerName = Gamemanager.playerHelper.getPlayerName(currentId)
	Gamemanager.playerHelper.removePlayerChild(oldPlayerName, currentId)
	Gamemanager.playerHelper.addPlayerChild(playerName.playerScene, currentId)
	
	if currentId == 1:
		currentId = 2
	elif currentId == 2:
		currentId = 1


	



	
