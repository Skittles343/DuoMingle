class_name PlayerSelectionMenu
extends Control

#Later -- I may come back and add a back button to restore a selection, maybe!
#Next -- Decided wheter or not I am making a num cursor or num button.
#Burning -- I need to find a better way of shawing which player turn it is, Maybe by the cursor method.

@export var playerPanel: PackedScene
@export var gridContainer: GridContainer
@export var playerNumButton: Button
@export var confirmButton: Button
@export var showCurrentIdButton: Button
@export var closeButton: Button
var filePath: String = "res://Important Systems/Resources/PlayerSelectionData/"
var currentId: int
var tempPlayerData: PlayerSelectionData
var readyToSpawn: bool


func _ready() -> void:
	inistiatePanel()

func inistiatePanel():
	currentId = 1
	readyToSpawn = false
	showCurrentIdButton.disabled = true
	showCurrentIdButton.text = "P" + str(currentId)
	SignalManager.PlayerPanelPressed.connect(spawnPlayer)
	spawnPanel()

func spawnPanel():
	for playerRes in DirAccess.get_files_at(filePath):
		var instantiatedPanel = playerPanel.instantiate()
		gridContainer.add_child(instantiatedPanel)
		var loadedPlayerRes = ResourceLoader.load(filePath + playerRes)
		instantiatedPanel.receiveData(loadedPlayerRes)

func spawnPlayer(playerData: PlayerSelectionData):
	readyToSpawn = true
	tempPlayerData = playerData
	SignalManager.stillWait.emit(true, tempPlayerData)


func confirmButtonPressed():
	if readyToSpawn:
		var oldPlayerName = Gamemanager.playerHelper.getPlayerName(currentId)
		Gamemanager.playerHelper.removePlayerChild(oldPlayerName, currentId)
		Gamemanager.playerHelper.addPlayerChild(tempPlayerData.playerScene, currentId)
	
	if currentId == 1:
		currentId = 2
	elif currentId == 2:
		currentId = 1
	
	readyToSpawn = false
	tempPlayerData = null
	showCurrentIdButton.text = "P" + str(currentId)
	SignalManager.stillWait.emit(false, null)
	confirmButton.focus_mode = Control.FOCUS_NONE

func playerNumButtonPressed():
	if currentId == 1:
		currentId = 2
	elif currentId == 2:
		currentId = 1
	showCurrentIdButton.text = "P" + str(currentId)
		
	playerNumButton.focus_mode = Control.FOCUS_NONE

func closeButtonPressed():
	Scenemanager.changeScene("DefaultUi")
	await get_tree().create_timer(0.5).timeout
	SignalManager.ShowUi.emit("MainMenu")


	
