class_name LevelSelectionPanel
extends PanelContainer

var selectionRes: LevelSelectionData
@export var nameLabel: Label
@export var photoTexture: TextureRect 

func _ready() -> void:
	pass

func receiveData(dataRes: LevelSelectionData):
	selectionRes = dataRes
	nameLabel.text = selectionRes.name
	photoTexture.texture = selectionRes.image

func removeData():
	selectionRes = null
	nameLabel.text = ""
	photoTexture.texture = null

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MouseButton.MOUSE_BUTTON_LEFT and event.is_pressed():
		SignalManager.LevelPanelPressed.emit(selectionRes)

func mouseEntered() -> void:
	scale = Vector2(1.10, 1.10)

func mouseExited() -> void:
	scale = Vector2(1.0, 1.0)
