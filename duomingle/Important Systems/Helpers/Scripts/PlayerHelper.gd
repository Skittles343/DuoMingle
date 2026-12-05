extends Node

@onready var marker: Marker2D = $Marker2D
@export var defaultPosit: Vector2
#Bug -- For some reason, even though there is a save res, it choses the other doesn't have a save res option.
var filePath: String = "res://Important Systems/Resources/LevelData/"
var checkableScenes: Dictionary = {}
var playerPos: Vector2

func _ready() -> void:
	SignalManager.PlayerHolderYourTime.connect(getThingsReady)

func addPlayerChild(playerToAdd: String, id: int):
	var packedPlayerScene: PackedScene = load(playerToAdd)
	if not packedPlayerScene == null:
		push_error("Sorry but this player's uid isn't working in the Player Helper")
		
		var instantiatedPlayerScene := packedPlayerScene.instantiate()
		instantiatedPlayerScene.playerId = id
		add_child(instantiatedPlayerScene)

func removePlayerChild(playerToRemove: String, id :int):
	for players in get_children():
		if players is Player:
			if players.playerName == playerToRemove and players.playerId == id:
				players.queue_free()
				return

func getPlayername(id: int):
	if id > 2 or id <= 0:
		push_error(" Why in the word is the inputed id '%s' ?" % id)
	for players in get_children():
			if players is Player:
				if players.playerId == id:
					return players.playerName
					continue

func getThingsReady():
	var scene = Gamemanager.sceneHolder.get_child(0).name
	if SaveManager.isLevelDataThere(scene) == true:
		var dict = SaveManager.loadLevelData(scene)
		#Print -- Here
		print("Yeah")
		SignalManager.checkPointNumPos.emit(dict["CheckpointId"])
		
	elif checkableScenes.has(scene):
		print("why")
		SignalManager.checkPointNumPos.emit(0)
	else:
		#await disablePlayerGravityMovement(true)
		Transitionalmanager.playSceneOpeningTransition()

func appendScene(Name: String, dictName: String, uid: String):
	
	var dictArray: Array
	#Need to make sure that I get the right dict name
	var dict: String
	if dictName == "Level" or dictName == "level":
		dict = "level"
	elif dictName == "ui" or dictName == "UI":
		dict = "ui"
	elif dictName == "players" or dictName == "Players":
		dict = "players"
		
	var packedUid = load(uid)
	if packedUid == null:
		push_error("The Uid Ain't right")
	
	#I need to remember that the dict name is first and the uid is the second
	dictArray.append(dict)
	dictArray.append(uid)
	checkableScenes[Name] = dictArray

func hasCheckPos(pos: Vector2):
	for child in get_children():
		if child is Player:
			child.global_position = pos
	#await disablePlayerGravityMovement(true)
	Transitionalmanager.playSceneOpeningTransition()

#func disablePlayerGravityMovement(should: bool):
	#for child : Player in get_children():
		#child.canMove = should
		#child.gravity = should

func defaultPos():
	for child in get_children():
		if child is Player:
			child.global_position = defaultPosit

func handleDeath():
	var scene = Gamemanager.sceneHolder.get_child(0)
	SignalManager.checkPointNumPos.emit(scene.checkPointHelper.checkPointId)

#func 

	

	 



	
