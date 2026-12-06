class_name PauseMenu
extends Control


#region Signal Funcs

func playButtonPressed():
	Gamemanager.pauseGame(false)
	get_parent().deleteUi()

func quitButtonPressed():
	Gamemanager.quitGame()


#endregion






	
