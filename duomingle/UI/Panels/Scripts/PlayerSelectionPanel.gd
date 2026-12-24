class_name PlayerSelectionPanel
extends PanelContainer

var selectionRes: PlayerSelectionData
@export var nameLabel: Label
@export var photoTexture: TextureRect 

func receiveData(dataRes: PlayerSelectionData):
	selectionRes = dataRes
	nameLabel.text = selectionRes.name
	photoTexture.texture = selectionRes.playerImage

func removeData():
	selectionRes = null
	nameLabel.text = ""
	photoTexture.texture = null

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MouseButton.MOUSE_BUTTON_LEFT and event.is_pressed():
		#Print -- Here
		print("I work")
		SignalManager.PlayerPanelPressed.emit(selectionRes)

func mouseEntered() -> void:
	scale = Vector2(1.10, 1.10)

func mouseExited() -> void:
	scale = Vector2(1.0, 1.0)
	






	
