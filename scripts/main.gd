extends Node2D

const CELL_SIZE := 40
const COLS := 16
const ROWS := 16
const TICK_INTERVAL := 0.3

@onready var _tick: Timer = $GameTick

func _ready() -> void:
	if has_node("Player"):
		$Player.died.connect(_on_player_died)
	_tick.timeout.connect(_on_tick)
	_tick.start(TICK_INTERVAL)
	queue_redraw()

func _draw() -> void:
	for x in COLS + 1:
		var px := x * CELL_SIZE
		draw_line(Vector2(px, 0), Vector2(px, ROWS * CELL_SIZE), Color(0.3, 0.3, 0.3))
	for y in ROWS + 1:
		var py := y * CELL_SIZE
		draw_line(Vector2(0, py), Vector2(COLS * CELL_SIZE, py), Color(0.3, 0.3, 0.3))

func _on_tick() -> void:
	for missile in get_tree().get_nodes_in_group("missiles"):
		missile.advance()
	if has_node("Player"):
		var player := $Player
		for missile in get_tree().get_nodes_in_group("missiles"):
			if missile.cell_pos == player.cell_pos:
				player.die()
				return

func _on_player_died() -> void:
	_tick.stop()
	get_tree().paused = true
