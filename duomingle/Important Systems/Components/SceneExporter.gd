@icon("uid://bfqtrkh5hrfye")
@tool
class_name SceneMaker
extends Node

#Todo -- I should try and make this instant

@export var scene: PackedScene
@export var itemHolder: Node
@export var stillMoving: bool:
	set(newBool):
		stillMoving = newBool
		IDK()


func IDK():
	if Engine.is_editor_hint():
		if stillMoving == false and itemHolder.get_child_count() != 0:
			for item in itemHolder.get_children():
				createScene(item.global_position)
		elif stillMoving == true and get_child_count() != 0:
			deleteScenes()
	else:
		deleteScenes()

func createScene(pos: Vector2):
	var sceneItem := scene.instantiate()
	add_child(sceneItem)
	sceneItem.global_position = pos

func deleteScenes():
	for sceneItem in get_children():
		sceneItem.queue_free()









	
