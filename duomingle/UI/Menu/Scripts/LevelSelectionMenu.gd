class_name LevelSelectionMenu
extends Control


#region vars
@export var levelSelectionPanel: PackedScene
@export var gridContainer: GridContainer
var filePath: String = "res://Important Systems/Resources/LevelSelectionData/"

#endregion

func _ready() -> void:
	spawnLevelPanel()
	SignalManager.LevelPanelPressed.connect(panelPressed)


func spawnLevelPanel():
	
	var levelSelectRes: Array[LevelSelectionData] = []
	
	for playerRes in DirAccess.get_files_at(filePath):
		var loadedPlayerRes = ResourceLoader.load(filePath + playerRes)
		levelSelectRes.append(loadedPlayerRes)
	
	levelSelectRes.sort_custom(func(a, b): 
		return a.orderIndex < b.orderIndex)
	
	for levelRes in levelSelectRes:
		var instantiatedPanel = levelSelectionPanel.instantiate()
		gridContainer.add_child(instantiatedPanel)
		instantiatedPanel.receiveData(levelRes)

func panelPressed(selectionRes: LevelSelectionData):
	Scenemanager.changeScene(selectionRes.sceneName)
	await get_tree().create_timer(0.5).timeout
	get_parent().deleteUi()




	
