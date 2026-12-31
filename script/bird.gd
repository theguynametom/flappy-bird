extends CharacterBody2D

const Gravity: int =1000
const Max_speed: int = 600
const jump_speed: int=-500
var flying:bool=false
var falling:bool=false
var start_pos: Vector2

func _ready() -> void:
	reset()
	position = start_pos
	print(position)
#cai ham reset de reset bird
func reset()->void:
	falling = false
	flying = false
	set_rotation(0)
#cai nay kiem soat chuyen dong bird
func _physics_process(delta: float) -> void:
	if flying or falling:
		velocity.y+= Gravity*delta
		#gioi hang toc do roi
		if velocity.y>Max_speed:
			velocity.y=Max_speed
		#animation
		if flying:
			$AnimatedSprite2D.play()
		elif falling:
			set_rotation(PI/2)
			$AnimatedSprite2D.stop()
		move_and_collide(velocity*delta)
	else:
		$AnimatedSprite2D.stop()

func flap():
	velocity.y=jump_speed
