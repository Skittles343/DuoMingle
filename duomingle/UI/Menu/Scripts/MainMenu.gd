class_name MainMenu
extends Control




func playButtonPressed():
	Scenemanager.changeScene("TestMap")
	get_parent().deleteUi()

func quitButtonPressed():
	Gamemanager.quitGame()





	
