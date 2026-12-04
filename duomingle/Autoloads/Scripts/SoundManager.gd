extends Node2D

@export var sfxContainer: Node
@export  var musicContainer: Node

func playSfx(Name: String):
	var sfxToPlay: AudioStreamPlayer
	for sound in sfxContainer.get_children():
		if sound.name == Name:
			sfxToPlay = sound
			return
		continue
	sfxToPlay.play()

func playMusic(Name: String, Position: float):
	pass






	
