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
