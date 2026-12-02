extends Node2D

@export_category("Movement") 
@export var SPEED = 500

var x_speed = SPEED
var y_speed = SPEED

# Up Left: -SPEED, -SPEED
# Up Right: SPEED, -SPEED
# Down Left: -SPEED, SPEED
# Down Right: SPEED, SPEED

var Up_Left = false
var Up_Right = false
var Down_Left = false
var Down_Right = false

@onready var tap_player = $Tap

@export_category("Collisions") 
@export var Top: Area2D = null
@export var Bottom: Area2D = null
@export var Left: Area2D = null
@export var Right: Area2D = null

@export_category("Positions")
@export var starting_position_markers: Array[SpawnPoint] = []
enum Direction { UP_LEFT, UP_RIGHT, DOWN_LEFT, DOWN_RIGHT }


func _ready() -> void:
	if starting_position_markers:
		var starting_position_marker = starting_position_markers.pick_random()
		position = starting_position_marker.position
		if starting_position_marker.starting_direction == Direction.UP_LEFT:
			reset_directions()
			Up_Left = true
		elif starting_position_marker.starting_direction == Direction.UP_RIGHT:
			reset_directions()
			Up_Right = true
		elif starting_position_marker.starting_direction == Direction.DOWN_LEFT:
			reset_directions()
			Down_Left = true
		elif starting_position_marker.starting_direction == Direction.DOWN_RIGHT:
			reset_directions()
			Down_Right = true
	
	if Top: Top.body_entered.connect(_on_top_body_entered)
	if Bottom: Bottom.body_entered.connect(_on_bottom_body_entered)
	if Left: Left.body_entered.connect(_on_left_body_entered)
	if Right: Right.body_entered.connect(_on_right_body_entered)


func _physics_process(delta: float) -> void:
	if Up_Left:
		x_speed = -SPEED
		y_speed = -SPEED
	elif Up_Right:
		x_speed = SPEED
		y_speed = -SPEED
	elif Down_Left:
		x_speed = -SPEED
		y_speed = SPEED
	elif Down_Right:
		x_speed = SPEED
		y_speed = SPEED
	
	position.x += x_speed * delta
	position.y += y_speed * delta


func reset_directions():
	Up_Left = false
	Up_Right = false
	Down_Left = false
	Down_Right = false


func _on_top_body_entered(_body: Node2D) -> void:
	tap_player.play()
	if Up_Left:
		reset_directions()
		Down_Left = true
		return
	elif Up_Right:
		reset_directions()
		Down_Right = true
		return


func _on_bottom_body_entered(_body: Node2D) -> void:
	tap_player.play()
	if Down_Right:
		reset_directions()
		Up_Right = true
		return
	elif Down_Left:
		reset_directions()
		Up_Left = true
		return


func _on_left_body_entered(_body: Node2D) -> void:
	tap_player.play()
	if Up_Left:
		reset_directions()
		Up_Right = true
		return
	elif Down_Left:
		reset_directions()
		Down_Right = true
		return


func _on_right_body_entered(_body: Node2D) -> void:
	tap_player.play()
	if Up_Right:
		reset_directions()
		Up_Left = true
		return
	elif Down_Right:
		reset_directions()
		Down_Left = true
		return
