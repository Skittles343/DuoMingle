extends Node

#For transitional manager and scene manager
signal SceneManagerReadyToChange
#For Player Holder and Scenemanager
signal PlayerHolderYourTime(sceneName: String)
#Checkpoints
signal Checked(numId: int)
#For Player Helper and CheckpointHelper
signal CheckPointNumPos(num: int)
signal DeathCheckPointNum(num: int)
#For anything wanting to show a UI
signal ShowUi(Name: String)
#For PlayerSelectionPanel and PlayerSelectionMenu
signal PlayerPanelPressed(playerName: String)
signal stillWait(wait: bool, correctRes: PlayerSelectionData)
#For LevelSelectionPanel and LevelSelectionMenu
signal LevelPanelPressed(selectionRes: LevelSelectionData)
