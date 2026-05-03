class_name Piggles extends CharacterBody2D

enum ShiftingState {
	SHIFTING_LEFT,
	SHIFTING_RIGHT,
}
enum AcceleratingState {
	ACCELERATING,
	DECELERATING,
	NORMALIZING,
}
enum JumpingState {
	ASCENDING,
	FLOATING,
	DESCENDING,
}

@export var lane: int
@export var max_velocity: Vector2
@export var vertical_limit: float

@onready var sprite: Sprite2D = $Sprite
@onready var collision_shape: CollisionShape2D = $CollisionShape
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var airtime: Timer = $Airtime

var _state: Dictionary
	
func _ready() -> void:
	position.x = Road.lane_positions[lane]

func _physics_process(delta: float) -> void:
	if not _state.has("jumping"):
		if Input.is_action_just_pressed("shift_left") and lane > 0:
			_state["shifting"] = ShiftingState.SHIFTING_LEFT
			# state.enter
			lane -= 1
		if Input.is_action_just_pressed("shift_right") and lane < 2:
			_state["shifting"] = ShiftingState.SHIFTING_RIGHT
			# state.enter
			lane += 1
		if Input.is_action_pressed("accelerate") and position.y > -vertical_limit:
			_state["accelerating"] = AcceleratingState.ACCELERATING
		if Input.is_action_pressed("decelerate") and position.y < vertical_limit:
			_state["accelerating"] = AcceleratingState.DECELERATING
		if Input.is_action_just_released("accelerate") or Input.is_action_just_released("decelerate"):
			_state["accelerating"] = AcceleratingState.NORMALIZING
		if Input.is_action_just_pressed("jump") and not _state.has("shifting"):
			_state["jumping"] = JumpingState.ASCENDING
			# state.enter
			animation_player.play("jump_ascending")
	
	match _state.get("shifting"):
		ShiftingState.SHIFTING_LEFT:
			if position.x <= Road.lane_positions[lane]:
				if Input.is_action_pressed("shift_left") and lane > 0:
					lane -= 1
				else:
					_state.erase("shifting")
					return
			velocity.x = -max_velocity.x
			rotation = rotate_toward(rotation, -PI/10, delta*10)
		ShiftingState.SHIFTING_RIGHT:
			if position.x >= Road.lane_positions[lane]:
				if Input.is_action_pressed("shift_right") and lane < 2:
					lane += 1
				else:
					_state.erase("shifting")
					return
			velocity.x = max_velocity.x
			rotation = rotate_toward(rotation, PI/10, delta*10)
		_:
			position.x = Road.lane_positions[lane]
			velocity.x = 0
			rotation = rotate_toward(rotation, 0, delta*10)
		
	match _state.get("accelerating"):
		AcceleratingState.ACCELERATING:
			if position.y < -vertical_limit:
				_state.erase("accelerating")
				return
			velocity.y = -max_velocity.y
		AcceleratingState.DECELERATING:
			if position.y > vertical_limit:
				_state.erase("accelerating")
				return
			velocity.y = max_velocity.y
		AcceleratingState.NORMALIZING:
			if position.y == 0:
				_state.erase("accelerating")
				return
			if position.y > 0:
				velocity.y = -max_velocity.y/2
			if position.y < 0:
				velocity.y = max_velocity.y/2
		_:
			velocity.y = 0
	
	match _state.get("jumping"):
		JumpingState.ASCENDING:
			collision_shape.disabled = true
		JumpingState.FLOATING:
			sprite.z_index = 10
			sprite.y_sort_enabled = false
		JumpingState.DESCENDING:
			pass
		_:
			collision_shape.disabled = false
			sprite.y_sort_enabled = true
			sprite.z_index = 0
	
	var new_position = velocity * delta
	var collision = move_and_collide(new_position)
	if collision:
		position += collision.get_remainder()

func jump_float() -> void:
	_state["jumping"] = JumpingState.FLOATING
	# state.enter
	airtime.start()
	
func jump_descend() -> void:
	_state["jumping"] = JumpingState.DESCENDING
	# state.enter
	animation_player.play("jump_descending")
	
func jump_land() -> void:
	_state.erase("jumping")
