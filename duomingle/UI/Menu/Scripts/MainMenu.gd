class_name MainMenu
extends Control




func playButtonPressed():
	Scenemanager.changeScene("TestMap")
	await get_tree().create_timer(0.5).timeout
	get_parent().deleteUi()

func playerButtonPressed():
	Scenemanager.changeScene("PlayerSelectionLevel")
	await get_tree().create_timer(0.5).timeout
	get_parent().deleteUi()

func quitButtonPressed():
	Gamemanager.quitGame()





	
