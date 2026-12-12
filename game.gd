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

const DEFAULT_PLAYER_NAMES: Array[String] = [
	"BLOCKOB",
	"TETRISLY",
	"STACKY McSTACKFACE",
	"BLOCKBUSTER",
	"TETRIMINATOR",
	"O-BVIOUSLY",
	"LINE DANCER",
	"DROP DEAD",
	"WELL STACKED",
	"TETRIX"
]

const BOARD_WIDTH: int = 10
const BOARD_HEIGHT: int = 20
const BORDER_OFFS: int = 1

const LINES_PER_LEVEL: int = 10

const LEVEL_SPEEDS: Array[float] = [
	1.00, 0.85, 0.70, 0.60, 0.50,
	0.40, 0.32, 0.25, 0.20, 0.15
]
const SOFT_DROP_SPEED: float = 0.05
const HARD_DROP_SPEED: float = 0.01

# Scoring configuration
const SCORE_SINGLE: int = 100
const SCORE_DOUBLE: int = 300
const SCORE_TRIPLE: int = 500
const SCORE_TETRIS: int = 800

const SCORE_SOFT_DROP: int = 1
const SCORE_HARD_DROP: int = 2

const directions := [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.DOWN]

const MOVE_REPEAT_DELAY: float = 0.12

const HIGH_SCORE_FILE: String = "user://highscores.json"

var move_timer: float = 0.0

var game_off: bool = false
var game_paused: bool = false
var hard_dropping: bool = false

var board: Array[Array] = []
var tetromino_bag: Array[int] = []

var curr_pos: Vector2i = Vector2i(BOARD_WIDTH / 2, 1)

var curr_tile: Array
var curr_tile_idx: int = 0
var next_tile: Array
var next_tile_idx: int = 0
var next_next_tile: Array
var next_next_tile_idx: int = 0
var curr_phase_idx: int = 0

var score: int = 0;
var lines_cleared: int = 0
var score_label_prefix: String
var level: int = 1
var hard_drop_distance: int = 0

var clearing_lines: bool = false
var line_clear_tween: Tween
var line_clear_flashes: Array[Polygon2D] = []

var high_scores: Array[Dictionary] = []

@onready var tilemap: TileMapLayer = %TileMapLayer
@onready var fall_timer: Timer = %FallTimer
@onready var atlas_source_id: int = tilemap.get_tile_set().get_source_id(0)
@onready var label_game_over: Node = %HUD.get_node("GameOverLabel")
@onready var label_score: Node = %HUD.get_node("ScoreLabel")
@onready var button_start: Node = %HUD.get_node("StartButton")
@onready var panel_next_tile: Node = %HUD.get_node("TilePanel")
@onready var map_next_tile: TileMapLayer = panel_next_tile.get_node("NextTileMap")
@onready var label_pause: Label = %HUD.get_node("PauseLabel")
@onready var pause_blink_timer: Timer = %HUD.get_node("PauseBlinkTimer")
@onready var label_level: Label = %HUD.get_node("LevelLabel")
@onready var label_level_progress: Label = %HUD.get_node("LevelProgressLabel")
@onready var level_progress_bar: ProgressBar = %HUD.get_node("LevelProgressBar")
@onready var button_high_scores: Button = %HUD.get_node("HighScoresButton")
@onready var panel_high_scores: PanelContainer = %HUD.get_node("HighScoresPanel")
@onready var scores_container: VBoxContainer = panel_high_scores.get_node("VBoxContainer/ScoresContainer")
@onready var button_close_high_scores: Button = panel_high_scores.get_node("VBoxContainer/CloseButton")
@onready var panel_name_entry: PanelContainer = %HUD.get_node("NameEntryPanel")
@onready var label_name_entry_score: Label = panel_name_entry.get_node("VBoxContainer/ScoreLabel")
@onready var name_input: LineEdit = panel_name_entry.get_node("VBoxContainer/NameInput")
@onready var button_submit_score: Button = panel_name_entry.get_node("VBoxContainer/SubmitButton")

func _ready() -> void:
	init_game()
	
func _process(delta: float) -> void:
	if game_off or game_paused or hard_dropping or clearing_lines:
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
	if can_move(Vector2i.DOWN):
		if hard_dropping:
			hard_drop_distance += 1
		elif fall_timer.wait_time == SOFT_DROP_SPEED:
			add_score(SCORE_SOFT_DROP)

	move_piece(Vector2i.DOWN)
			
func _on_pause_blink_timer_timeout() -> void:
	label_pause.visible = !label_pause.visible

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		toggle_pause()
		return

	if game_off or game_paused or hard_dropping or clearing_lines:
		return

	if event.is_action_pressed("soft_drop"):
		fall_timer.wait_time = SOFT_DROP_SPEED
		fall_timer.start()

	elif event.is_action_released("soft_drop"):
		update_fall_speed()
		fall_timer.start()

	elif event.is_action_pressed("rotate"):
		rotate_tile()

	elif event.is_action_pressed("hard_drop"):
		hard_dropping = true
		hard_drop_distance = 0
		fall_timer.wait_time = HARD_DROP_SPEED
		fall_timer.start()
				
func init_game() -> void:
	game_off = true
	
	score_label_prefix = label_score.text
	label_level_progress.text = ""

	fall_timer.timeout.connect(_on_fall_timer_timeout)
	pause_blink_timer.timeout.connect(_on_pause_blink_timer_timeout)
	button_start.pressed.connect(new_game)

	fall_timer.stop()
	pause_blink_timer.stop()
	
	reset_game_labels()
	
	button_high_scores.pressed.connect(show_high_scores)
	button_close_high_scores.pressed.connect(hide_high_scores)
	panel_high_scores.hide()
	load_high_scores()
	button_submit_score.pressed.connect(submit_high_score)
	panel_name_entry.hide()
	
func new_game() -> void:
	cancel_line_clear_animation()
	pause_game()

	reset_game_labels()

	game_off = false
	hard_dropping = false
	hard_drop_distance = 0

	score = 0
	level = 1
	lines_cleared = 0
	update_fall_speed()
	update_level_display()

	label_score.text = "%s 0" % score_label_prefix

	curr_pos = Vector2i(BOARD_WIDTH / 2, 1)

	map_next_tile.clear()
	initialize_board()
	tetromino_bag.clear()

	var current: Dictionary = pick_tile()
	var next: Dictionary = pick_tile()
	var next_next: Dictionary = pick_tile()

	curr_tile = current["tile"]
	curr_tile_idx = current["idx"]

	next_tile = next["tile"]
	next_tile_idx = next["idx"]

	next_next_tile = next_next["tile"]
	next_next_tile_idx = next_next["idx"]

	curr_phase_idx = 0

	print_next_tile()
	print_curr_tile(true)

	move_timer = 0.0
	update_fall_speed()
	fall_timer.start()
		
func reset_game_labels() -> void:
	label_game_over.hide()
	label_pause.hide()
	
func initialize_board() -> void:
	board.clear()
	clear_board()
	
	for y in range(BOARD_HEIGHT):
		var row: Array[int] = []

		for x in range(BOARD_WIDTH):
			row.append(0)
		
		board.append(row)

func clear_board() -> void:
	for y in range(BOARD_HEIGHT):
		for x in range(BOARD_WIDTH):
			tilemap.erase_cell(Vector2i(x + 1, y + 1))
			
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

	# Award hard drop bonus
	if hard_dropping:
		add_score(hard_drop_distance * SCORE_HARD_DROP)

	hard_drop_distance = 0

	# Find completed lines
	var completed_lines: Array[int] = get_completed_lines()

	if not completed_lines.is_empty():
		clearing_lines = true
		fall_timer.stop()
		animate_line_clear(completed_lines)
	else:
		continue_after_lock()
								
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
	
func print_next_tile() -> void:
	map_next_tile.clear()

	var tile_size: Vector2i = map_next_tile.tile_set.tile_size
	var parent_control: Control = map_next_tile.get_parent() as Control

	# Determine the tetromino's bounding box
	var min_x: int = 999
	var max_x: int = -999
	var min_y: int = 999
	var max_y: int = -999

	for cell: Vector2i in next_tile:
		min_x = mini(min_x, cell.x)
		max_x = maxi(max_x, cell.x)
		min_y = mini(min_y, cell.y)
		max_y = maxi(max_y, cell.y)

	var tile_width: int = max_x - min_x + 1
	var tile_height: int = max_y - min_y + 1

	# Center the tetromino in pixel coordinates
	map_next_tile.position = Vector2(
		(parent_control.size.x - tile_width * tile_size.x) / 2.0 - min_x * tile_size.x,
		(parent_control.size.y - tile_height * tile_size.y) / 2.0 - min_y * tile_size.y
	)

	# Draw the tetromino using its original coordinates
	var atlas_cell: Vector2i = Vector2i(next_tile_idx, 0)

	for cell: Vector2i in next_tile:
		map_next_tile.set_cell(cell, atlas_source_id, atlas_cell)
				
func refill_bag() -> void:
	tetromino_bag.clear()

	for i in range(7):
		tetromino_bag.append(i)

	tetromino_bag.shuffle()

func pick_tile() -> Dictionary:
	if tetromino_bag.is_empty():
		refill_bag()

	var idx: int = tetromino_bag.pop_back()

	return {
		"idx": idx,
		"tile": tetrominos[idx][0]
	}
	
func set_next_tile() -> void:
	curr_pos = Vector2i(BOARD_WIDTH / 2, 1)
	
	curr_tile = next_tile
	curr_tile_idx = next_tile_idx

	next_tile = next_next_tile
	next_tile_idx = next_next_tile_idx

	var upcoming: Dictionary = pick_tile()

	next_next_tile = upcoming["tile"]
	next_next_tile_idx = upcoming["idx"]

	print_next_tile()

	curr_phase_idx = 0	

func toggle_pause() -> void:
	if game_off or hard_dropping:
		return

	game_paused = !game_paused

	if game_paused:
		fall_timer.stop()
		pause_blink_timer.start()
		label_pause.show()
	else:
		pause_blink_timer.stop()
		label_pause.hide()
		fall_timer.start()

func pause_game() -> void:
	game_paused = false
	pause_blink_timer.stop()
	label_pause.hide()

func add_score(points: int) -> void:
	score += points
	label_score.text = "%s %d" % [score_label_prefix, score]
	
func score_cleared_lines(lines: int) -> void:
	var points: int = 0

	match lines:
		1:
			points = SCORE_SINGLE
		2:
			points = SCORE_DOUBLE
		3:
			points = SCORE_TRIPLE
		4:
			points = SCORE_TETRIS

	if points > 0:
		add_score(points * level)

	lines_cleared += lines
	update_level()
	update_level_display()
			
func get_completed_lines() -> Array[int]:
	var completed_lines: Array[int] = []

	for y in range(BOARD_HEIGHT):
		var full: bool = true

		for x in range(BOARD_WIDTH):
			if board[y][x] == 0:
				full = false
				break

		if full:
			completed_lines.append(y)

	return completed_lines
	
func remove_completed_lines(rows: Array[int]) -> void:
	for i in range(rows.size() - 1, -1, -1):
		board.remove_at(rows[i])

	for i in range(rows.size()):
		var empty_row: Array[int] = []

		for x in range(BOARD_WIDTH):
			empty_row.append(0)

		board.insert(0, empty_row)
		
func draw_board() -> void:
	clear_board()

	for y in range(BOARD_HEIGHT):
		for x in range(BOARD_WIDTH):
			var tile_idx: int = board[y][x]

			if tile_idx != 0:
				tilemap.set_cell(
					Vector2i(x + BORDER_OFFS, y + BORDER_OFFS),
					atlas_source_id,
					Vector2i(tile_idx - BORDER_OFFS, 0)
				)
						
func animate_line_clear(rows: Array[int]) -> void:
	var tile_size: Vector2i = tilemap.tile_set.tile_size

	line_clear_flashes.clear()

	for row: int in rows:
		var flash: Polygon2D = Polygon2D.new()

		flash.polygon = PackedVector2Array([
			Vector2(-tile_size.x / 2.0, -tile_size.y / 2.0),
			Vector2((BOARD_WIDTH - 0.5) * tile_size.x, -tile_size.y / 2.0),
			Vector2((BOARD_WIDTH - 0.5) * tile_size.x, tile_size.y / 2.0),
			Vector2(-tile_size.x / 2.0, tile_size.y / 2.0)
		])

		flash.position = tilemap.map_to_local(
			Vector2i(BORDER_OFFS, row + BORDER_OFFS)
		)

		flash.color = Color(1.0, 1.0, 1.0, 0.0)
		flash.z_index = 100

		tilemap.add_child(flash)
		line_clear_flashes.append(flash)

	# Two short flashes
	line_clear_tween = create_tween()

	line_clear_tween.tween_method(
		_set_line_flash_alpha.bind(line_clear_flashes),
		0.0, 0.85, 0.07
	)
	line_clear_tween.tween_method(
		_set_line_flash_alpha.bind(line_clear_flashes),
		0.85, 0.0, 0.07
	)
	line_clear_tween.tween_method(
		_set_line_flash_alpha.bind(line_clear_flashes),
		0.0, 0.85, 0.07
	)
	line_clear_tween.tween_method(
		_set_line_flash_alpha.bind(line_clear_flashes),
		0.85, 0.0, 0.07
	)

	line_clear_tween.tween_callback(
		_finish_line_clear.bind(rows, line_clear_flashes)
	)

func _set_line_flash_alpha(
	alpha: float,
	flashes: Array[Polygon2D]
) -> void:
	for flash: Polygon2D in flashes:
		if is_instance_valid(flash):
			flash.color = Color(1.0, 1.0, 1.0, alpha)
			
func _finish_line_clear(
	rows: Array[int],
	flashes: Array[Polygon2D]
) -> void:
	for flash: Polygon2D in flashes:
		if is_instance_valid(flash):
			flash.queue_free()

	line_clear_flashes.clear()
	line_clear_tween = null

	remove_completed_lines(rows)
	draw_board()

	score_cleared_lines(rows.size())

	clearing_lines = false

	continue_after_lock()
	
func continue_after_lock() -> void:
	set_next_tile()

	# Check whether the new tetromino can spawn
	if can_move(Vector2i.ZERO):
		game_off = false
		hard_dropping = false
		print_curr_tile(true)
		update_fall_speed()
		fall_timer.start()
	else:
		game_off = true
		hard_dropping = false
		label_game_over.show()
		fall_timer.stop()

		if qualifies_high_score():
			show_name_entry()
						
func cancel_line_clear_animation() -> void:
	if line_clear_tween != null and line_clear_tween.is_running():
		line_clear_tween.kill()

	for flash: Polygon2D in line_clear_flashes:
		if is_instance_valid(flash):
			flash.queue_free()

	line_clear_flashes.clear()
	line_clear_tween = null
	clearing_lines = false
					
func update_level() -> void:
	var new_level: int = (lines_cleared / LINES_PER_LEVEL) + 1

	if new_level != level:
		level = new_level
		update_fall_speed()
		update_level_display()

func update_fall_speed() -> void:
	var speed_index: int = mini(level - 1, LEVEL_SPEEDS.size() - 1)
	fall_timer.wait_time = LEVEL_SPEEDS[speed_index]

func update_level_display() -> void:
	var progress: int = lines_cleared % LINES_PER_LEVEL

	label_level.text = "Level: %d" % level

	label_level_progress.text = "%d / %d" % [
		progress,
		LINES_PER_LEVEL
	]

	level_progress_bar.max_value = LINES_PER_LEVEL
	level_progress_bar.value = progress
	
func show_high_scores() -> void:
	update_high_scores_display()
	panel_high_scores.show()

func hide_high_scores() -> void:
	panel_high_scores.hide()

func update_high_scores_display() -> void:
	# Remove previous entries
	for child: Node in scores_container.get_children():
		scores_container.remove_child(child)
		child.queue_free()

	if high_scores.is_empty():
		var empty_label: Label = Label.new()
		empty_label.text = "No high scores yet"
		empty_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		scores_container.add_child(empty_label)
		return

	for i in range(high_scores.size()):
		var entry: Dictionary = high_scores[i]

		var score_label: Label = Label.new()
		score_label.text = "%d. %s  -  %d" % [
			i + 1,
			entry["name"],
			entry["score"]
		]

		scores_container.add_child(score_label)

func load_high_scores() -> void:
	high_scores.clear()

	if not FileAccess.file_exists(HIGH_SCORE_FILE):
		return

	var file: FileAccess = FileAccess.open(HIGH_SCORE_FILE, FileAccess.READ)

	if file == null:
		push_warning("Could not open high-score file.")
		return

	var data: Variant = JSON.parse_string(file.get_as_text())
	file.close()

	if not data is Array:
		push_warning("Invalid high-score file format.")
		return

	for entry: Variant in data:
		if entry is Dictionary:
			if entry.has("name") and entry.has("score"):
				high_scores.append({
					"name": str(entry["name"]),
					"score": int(entry["score"])
				})
				
func save_high_scores() -> void:
	var file: FileAccess = FileAccess.open(HIGH_SCORE_FILE, FileAccess.WRITE)

	if file == null:
		push_warning("Could not save high-score file.")
		return

	file.store_string(JSON.stringify(high_scores, "\t"))
	file.close()
	
func qualifies_high_score() -> bool:
	if high_scores.size() < 10:
		return true

	var lowest_score: int = int(high_scores[0]["score"])

	for entry: Dictionary in high_scores:
		lowest_score = mini(lowest_score, int(entry["score"]))

	return score > lowest_score
	
func get_random_player_name() -> String:
	return DEFAULT_PLAYER_NAMES.pick_random()
	
func show_name_entry() -> void:
	label_name_entry_score.text = "Your score: %d" % score
	name_input.text = ""
	name_input.placeholder_text = get_random_player_name()

	panel_name_entry.show()
	name_input.grab_focus()
	
func submit_high_score() -> void:
	var player_name: String = name_input.text.strip_edges()

	if player_name.is_empty():
		player_name = name_input.placeholder_text

	high_scores.append({
		"name": player_name,
		"score": score
	})

	high_scores.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return int(a["score"]) > int(b["score"])
	)

	if high_scores.size() > 10:
		high_scores.resize(10)

	save_high_scores()
	panel_name_entry.hide()
	update_high_scores_display()
	
									
