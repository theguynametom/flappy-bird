#cái nào ghi là pipe timer thì đó là thời gian để gọi screen pipe
#có thể chỉnh ở wait time
extends Node2D
@export var pipe_screne: PackedScene
@onready var music_main: AudioStreamPlayer = $Node/music_main
@onready var hit_sound: AudioStreamPlayer = $Node/KickSoundEffectGYk8Mpt
@onready var point: AudioStreamPlayer = $Node/AudioStreamPlayer

var game_run: bool
var game_over: bool
var scroll: int=0
var score
var scroll_speed: int=4
var screen_size: Vector2i
var ground_height: int =1920
var pipes: Array
const Pipe_delay: int = 50
#chỉnh cái này để chỉnh lệt của pipe
const pipe_range: int = 150

func _ready() -> void:
	music_main.play()
	screen_size= get_window().size
	new_game()
	ground_height =$ground.get_node("Sprite2D").texture.get_height()
#thang nay reset game khi thua hoac bat dau choi
func new_game()->void:
	game_run=false
	game_over=false
	score=0
	$scored.text="SCORED: " + str(score)
	pipes.clear()
	generate_pipes()
	$bird.reset()


#controler
func _input(event) -> void:
	if game_over==false:
		#kiem tra xem chuot da dc bam chua
		if event is InputEventMouseButton:
			if event.button_index==MOUSE_BUTTON_LEFT and event.pressed:
				#kiem tra xem game co dang chay ko
				if game_run==false:
					start_game()
				#neu chay thi chay animation
				else:
					if $bird.flying:
						$bird.flap()
#start game
func start_game():
	game_run=true
	$bird.flying =true
	$bird.flap()
	$"pipe timer".start()

#cho lap cai dat ben duoi
func _process(delta: float) -> void:
	if game_run:
		#update scroll
		scroll+=scroll_speed
		#kiem tra xem no co vuot screen
		if scroll>=screen_size.x:
			#reset ve lai ban dau
			scroll=0
		#dong duoi lam cho dat duy chuyen
		$ground.position.x=-scroll
		for pipe in pipes:
			pipe.position.x-=scroll_speed
#tốt độ tạo pipe
func _on_pipe_timer_timeout() -> void:
	generate_pipes()
#hàm này để tạo ra pipe
func generate_pipes():
	var pipe=pipe_screne.instantiate()
	#xát định pipe trục x
	pipe.position.x=screen_size.x+Pipe_delay
	#xát đinh pipe trục y
	pipe.position.y=(screen_size.y - ground_height)/2 + randi_range(-pipe_range, pipe_range)
	#2 dòng connect này để kết nói với hàm
	pipe.get_node("pipe").hit.connect(bird_hit)
	pipe.get_node("pipe").scored.connect(scored)
	add_child(pipe)
	pipes.append(pipe)
	
func scored():
	point.play()
	score+=1
	$scored.text="SCORED: " + str(score)
#stop game
func stop_game():
	$"pipe timer".stop()
	$bird.flying=false
	game_run=false
	game_over=true
#su li va cham
func bird_hit():
	music_main.stop()
	hit_sound.play()
	$bird.falling=true
	stop_game()
#va cham duoi dat
func _on_ground_hit() -> void:
	$bird.falling=false
	stop_game()
