extends CharacterBody2D

signal died

const CELL_SIZE := 40
const COLS := 16
const ROWS := 16

var cell_pos := Vector2i(8, 8):
	set = _set_cell

func _set_cell(v: Vector2i) -> void:
	cell_pos = v
	position = Vector2(cell_pos * CELL_SIZE) + Vector2(CELL_SIZE * 0.5, CELL_SIZE * 0.5)

func _ready() -> void:
	add_to_group("player")
	self.cell_pos = Vector2i(8, 8)
	queue_redraw()

func _process(_delta: float) -> void:
	var dir := Vector2i.ZERO
	if Input.is_action_just_pressed("move_up"):
		dir = Vector2i(0, -1)
	elif Input.is_action_just_pressed("move_down"):
		dir = Vector2i(0, 1)
	elif Input.is_action_just_pressed("move_left"):
		dir = Vector2i(-1, 0)
	elif Input.is_action_just_pressed("move_right"):
		dir = Vector2i(1, 0)
	if dir != Vector2i.ZERO:
		_try_move(dir)

func _try_move(dir: Vector2i) -> void:
	var target := cell_pos + dir
	if target.x < 0 or target.x >= COLS or target.y < 0 or target.y >= ROWS:
		return
	self.cell_pos = target
	for missile in get_tree().get_nodes_in_group("missiles"):
		if missile.cell_pos == cell_pos:
			die()
			return

func _draw() -> void:
	draw_rect(Rect2(-18, -18, 36, 36), Color(0.2, 0.5, 1.0))

func die() -> void:
	died.emit()
	queue_free()
