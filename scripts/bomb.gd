extends Area2D

const CELL_SIZE := 40
const COLS := 16
const ROWS := 16

var cell_pos := Vector2i.ZERO:
	set = _set_cell
var move_dir := Vector2i.ZERO
var speed := 1

func _set_cell(v: Vector2i) -> void:
	cell_pos = v
	position = Vector2(cell_pos * CELL_SIZE) + Vector2(CELL_SIZE * 0.5, CELL_SIZE * 0.5)

func _ready() -> void:
	add_to_group("missiles")
	body_entered.connect(_on_body_entered)
	self.cell_pos = cell_pos
	queue_redraw()

func advance() -> void:
	self.cell_pos += move_dir * speed
	if cell_pos.x < -2 or cell_pos.x > COLS + 1 or cell_pos.y < -2 or cell_pos.y > ROWS + 1:
		queue_free()

func _draw() -> void:
	draw_rect(Rect2(-18, -18, 36, 36), Color(1.0, 0.2, 0.1))
	var inset := Rect2(-14, -14, 28, 28)
	if speed == 2:
		draw_rect(inset, Color(1.0, 0.6, 0.1))
	else:
		draw_rect(inset, Color(1.0, 0.3, 0.2))

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		body.die()
