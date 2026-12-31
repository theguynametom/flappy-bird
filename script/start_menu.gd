extends Node2D
@onready var play: Button = $play
@onready var quit: Button = $quit

func _ready() -> void:
	play.pressed.connect(start_game)
	quit.pressed.connect(quit_game)
func start_game()->void:
	var a:PackedScene=load("res://screen/main_game.tscn")
	get_tree().change_scene_to_packed(a)

func quit_game()->void:
	get_tree().quit()
