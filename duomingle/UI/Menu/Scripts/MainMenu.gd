class_name MainMenu
extends Control




func playButtonPressed():
	Scenemanager.changeScene("PlayerSelectionLevel")
	await get_tree().create_timer(0.5).timeout
	get_parent().deleteUi()

func playerButtonPressed():
	Scenemanager.changeScene("PlayerSelectionLevel")
	await get_tree().create_timer(0.5).timeout
	get_parent().deleteUi()

func levelButtonPressed():
	Scenemanager.changeScene("DefaultUi")
	await get_tree().create_timer(0.5).timeout
	SignalManager.ShowUi.emit("LevelSelectionMenu")
	#get_parent().deleteUi()

func quitButtonPressed():
	Gamemanager.quitGame()





	
