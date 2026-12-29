class_name UIHolder
extends CanvasLayer

#  Todo -- When I am ready, I need to change how the menu's look. Cause they ugly

#region Variables

# UI dictionary
var UIS: Dictionary = {
	"PauseMenu": "uid://lu3qutxmrnsc",
	"MainMenu": "uid://dr7vbkp322bq2",
	"PlayerSelectionMenu": "uid://buw8imk64o3ku",
	"LevelSelectionMenu": "uid://b8vqaylvbtxyo"
}
#endregion

#region Functions

func _ready() -> void:
	SignalManager.ShowUi.connect(getUi)

func getUi(Name: String):
	if UIS.has(Name) == false:
		push_error("The UI Name '%s' isn't there" % Name)
		return
		
	var Uid: String = UIS[Name]
	var packedScene := load(Uid)
	if packedScene == null:
		push_error("The Uid for '%s' isn't working ")
		return
		
	var instantiatedUid = packedScene.instantiate()
	if get_child_count() != 0:
		await deleteUi()
		add_child(instantiatedUid)
		return
	
	add_child(instantiatedUid)

func deleteUi():
	for uiChild in get_children():
		uiChild.queue_free()

#endregion
