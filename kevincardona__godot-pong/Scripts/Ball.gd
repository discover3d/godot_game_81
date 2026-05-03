extends KinematicBody2D

export var particles_default_timeout = 0.1
export var default_speed = 500
export var speed_increment = 40
export var default_y_vel = 10
export var default_x_vel = 100

var game
var particles
var particles_timeout = 0
var speed = default_speed
var y_velocity = 1
var x_velocity = 1

func _physics_process(delta):
	move_ball(delta)
	handle_particles()
	
func _reset_ball():
	position.x = 512
	position.y = 303
	speed = default_speed
	
func trigger_particles():
	particles_timeout = particles_default_timeout
	
func handle_particles():
	if(particles_timeout > 0):
		particles.emitting = true
	elif(particles.emitting):
		particles.emitting = false
	#particles.gravity = Vector2(-x_velocity, -y_velocity).normalized() * 10
	
func move_ball(delta):
	var velocity = Vector2()
	velocity.x = x_velocity
	velocity.y = y_velocity
	
	var collision_info = move_and_collide(velocity.normalized() * speed * delta)
	if collision_info:
		var collider_name = collision_info.collider.name
		if(collider_name == "Top" || collider_name == "Bottom"):
			y_velocity *= -1
		elif(collider_name == "Player 1"):
			trigger_particles()
			x_velocity = 1
			speed += speed_increment
		elif(collider_name == "Player 2"):
			trigger_particles()
			x_velocity = -1
			speed += speed_increment
	particles_timeout -= delta
		
func _on_Left_body_entered(_body):
	_reset_ball()

func _on_Right_body_entered(_body):
	_reset_ball()
	
func _ready():
	particles = get_node("CPUParticles2D")
	_reset_ball()
