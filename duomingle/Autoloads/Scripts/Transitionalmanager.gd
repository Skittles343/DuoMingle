extends Node

#Vars
@export var defaultTransition: String = "Horizontal"
#Node Children
@export var animPlayer: AnimationPlayer
#During transition
var isTransitioning: bool

#func _ready() -> void:
	#SignalManager.TransitionalManagerReadyToReveal.connect(playSceneOpeningTransition)

func playSceneClosingTransition(transition: String = defaultTransition ): 
	animPlayer.play(transition + "-Close")
	isTransitioning = true

func playSceneOpeningTransition(transition: String = defaultTransition ): 
	animPlayer.play(transition + "-Open")
	isTransitioning = false

func changeScene():
	SignalManager.SceneManagerReadyToChange.emit()







	
