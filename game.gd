extends Node

var i_tetromino: Array[Array]  = [
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(3, 1)], # 0 degrees
	[Vector2i(2, 0), Vector2i(2, 1), Vector2i(2, 2), Vector2i(2, 3)], # 90 degrees
	[Vector2i(0, 2), Vector2i(1, 2), Vector2i(2, 2), Vector2i(3, 2)], # 180 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(1, 2), Vector2i(1, 3)]  # 270 degrees
]
 
var t_tetromino: Array[Array]  = [
	[Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1)], # 0 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(2, 1), Vector2i(1, 2)], # 90 degrees
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(1, 2)], # 180 degrees
	[Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(1, 2)]  # 270 degrees
]
 
var o_tetromino: Array[Array]  = [
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1)], # All rotations are the same
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1)], # All rotations are the same
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1)], # All rotations are the same
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1)]  # All rotations are the same
]
 
var z_tetromino: Array[Array]  = [
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(1, 1), Vector2i(2, 1)], # 0 degrees
	[Vector2i(2, 0), Vector2i(1, 1), Vector2i(2, 1), Vector2i(1, 2)], # 90 degrees
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(1, 2), Vector2i(2, 2)], # 180 degrees
	[Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(0, 2)]  # 270 degrees
]
 
var s_tetromino: Array[Array]  = [
	[Vector2i(1, 0), Vector2i(2, 0), Vector2i(0, 1), Vector2i(1, 1)], # 0 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(2, 1), Vector2i(2, 2)], # 90 degrees
	[Vector2i(1, 1), Vector2i(2, 1), Vector2i(0, 2), Vector2i(1, 2)], # 180 degrees
	[Vector2i(0, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(1, 2)]  # 270 degrees
]
 
var l_tetromino: Array[Array]  = [
	[Vector2i(2, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1)], # 0 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(1, 2), Vector2i(2, 2)], # 90 degrees
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(0, 2)], # 180 degrees
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(1, 1), Vector2i(1, 2)]  # 270 degrees
]
 
var j_tetromino: Array[Array]  = [
	[Vector2i(0, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1)], # 0 degrees
	[Vector2i(1, 0), Vector2i(2, 0), Vector2i(1, 1), Vector2i(1, 2)], # 90 degrees
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(2, 2)], # 180 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(0, 2), Vector2i(1, 2)]  # 270 degrees
]

# entspricht Atlas Reihenfolge
var tetrominos: Array[Array]  = [
	i_tetromino,
	t_tetromino,
	o_tetromino,
	z_tetromino,
	s_tetromino,
	l_tetromino,
	j_tetromino
]

const BOARD_WIDTH: int = 10
const BOARD_HEIGHT: int = 20
const BORDER_OFFS: int = 1

const NORMAL_SPEED: float = 1.0
const SOFT_DROP_SPEED: float = 0.05
const HARD_DROP_SPEED: float = 0.01

const directions := [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.DOWN]

const MOVE_REPEAT_DELAY: float = 0.12

var move_timer: float = 0.0

var game_off: bool = false

var board: Array[Array] = []
var tetromino_bag: Array[int] = []

var curr_pos: Vector2i = Vector2i(BOARD_WIDTH / 2, 1)

var curr_tile: Array
var curr_tile_idx: int = 0
var curr_phase_idx: int = 0

@onready var tilemap: TileMapLayer = %TileMapLayer
@onready var fall_timer: Timer = %FallTimer
@onready var atlas_source_id: int = tilemap.get_tile_set().get_source_id(0)


func initialize_board() -> void:
	board.clear()

	for y in range(BOARD_HEIGHT):
		var row: Array[int] = []

		for x in range(BOARD_WIDTH):
			row.append(0)
		
		board.append(row)


func _ready() -> void:
	initialize_board()
	set_next_tile()
	print_curr_tile(true)
	fall_timer.timeout.connect(_on_fall_timer_timeout)
	fall_timer.start()

func _process(delta: float) -> void:
	if game_off:
		return

	if Input.is_action_pressed("move_left"):
		move_timer -= delta
		if move_timer <= 0.0:
			move_piece(Vector2i.LEFT)
			move_timer = MOVE_REPEAT_DELAY

	elif Input.is_action_pressed("move_right"):
		move_timer -= delta
		if move_timer <= 0.0:
			move_piece(Vector2i.RIGHT)
			move_timer = MOVE_REPEAT_DELAY

	else:
		move_timer = 0.0
			
func _on_fall_timer_timeout() -> void:
	move_piece(Vector2i.DOWN)
		
func _unhandled_input(event: InputEvent) -> void:
	if game_off:
		return
	
	if event.is_action_pressed("soft_drop"):
		fall_timer.wait_time = SOFT_DROP_SPEED
		fall_timer.start()

	elif event.is_action_released("soft_drop"):
		fall_timer.wait_time = NORMAL_SPEED
		fall_timer.start()

	elif event.is_action_pressed("rotate"):
		rotate_tile()

	elif event.is_action_pressed("hard_drop"):
		game_off = true
		fall_timer.wait_time = HARD_DROP_SPEED
		fall_timer.start()

func rotate_tile() -> void:
	if !can_rotate():
		return
		
	curr_phase_idx = (curr_phase_idx + 1) % 4
	print_curr_tile(false)
	curr_tile = tetrominos[curr_tile_idx][curr_phase_idx]
	print_curr_tile(true)
	
func move_piece(dir: Vector2i) -> void:
	if can_move(dir):
		print_curr_tile(false)
		curr_pos += dir
		print_curr_tile(true)
	elif dir == Vector2i.DOWN:
		lock_piece()

func lock_piece() -> void:
	# Transfer current tetromino to the board
	for t: Vector2i in curr_tile:
		var pos: Vector2i = curr_pos + t - Vector2i(BORDER_OFFS, BORDER_OFFS)
		board[pos.y][pos.x] = curr_tile_idx + BORDER_OFFS

	# Spawn next tetromino
	set_next_tile()

	# Check whether the new tetromino can spawn
	if can_move(Vector2i.ZERO):
		game_off = false
		print_curr_tile(true)
	else:
		game_off = true
		print("GAME OVER")
		fall_timer.stop()

func can_rotate() -> bool:
	var temp_phase_idx = (curr_phase_idx + 1) % 4
	var check_tile = tetrominos[curr_tile_idx][temp_phase_idx]	
	for t: Vector2i in check_tile:
		var check_pos: Vector2i = curr_pos + t

		if not is_free(check_pos):
			return false

	return true
	
func can_move(dir: Vector2i) -> bool:
	for t: Vector2i in curr_tile:
		var check_pos: Vector2i = curr_pos + t + dir

		if not is_free(check_pos):
			return false

	return true


func is_free(pos: Vector2i) -> bool:
	if pos.x < BORDER_OFFS or pos.x >= BOARD_WIDTH + BORDER_OFFS:
		return false

	if pos.y < BORDER_OFFS or pos.y >= BOARD_HEIGHT + BORDER_OFFS:
		return false

	# check if board cell is empty
	return board[pos.y - BORDER_OFFS][pos.x - BORDER_OFFS] == 0
	
func print_curr_tile(mode: bool) -> void:
	for i in curr_tile.size():
		var cell: Vector2i = curr_pos + curr_tile[i]
		var atlas_cell: Vector2i = Vector2i(curr_tile_idx, 0)
		if (mode):
			tilemap.set_cell(cell, atlas_source_id, atlas_cell)
		else:
			tilemap.erase_cell(cell)
	
func refill_bag() -> void:
	tetromino_bag.clear()

	for i in range(7):
		tetromino_bag.append(i)

	tetromino_bag.shuffle()

func set_next_tile() -> void:
	if tetromino_bag.is_empty():
		refill_bag()
	curr_tile_idx = tetromino_bag.pop_back()	
	curr_phase_idx = 0;
	curr_tile = tetrominos[curr_tile_idx][curr_phase_idx]	
	
