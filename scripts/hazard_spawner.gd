extends Node2D

const CELL_SIZE := 40
const COLS := 16
const ROWS := 16

@export var bomb_scene: PackedScene
@export var spawn_interval: float = 1.0

@onready var _timer: Timer = $Timer

func _ready() -> void:
	_timer.timeout.connect(_spawn_missile)
	_timer.start(spawn_interval)

func _spawn_missile() -> void:
	if bomb_scene == null:
		return

	var missile := bomb_scene.instantiate()
	var edge := randi() % 4

	match edge:
		0:
			missile.cell_pos = Vector2i(randi() % COLS, -1)
			missile.move_dir = Vector2i(0, 1)
		1:
			missile.cell_pos = Vector2i(randi() % COLS, ROWS)
			missile.move_dir = Vector2i(0, -1)
		2:
			missile.cell_pos = Vector2i(-1, randi() % ROWS)
			missile.move_dir = Vector2i(1, 0)
		3:
			missile.cell_pos = Vector2i(COLS, randi() % ROWS)
			missile.move_dir = Vector2i(-1, 0)

	if randf() < 0.25:
		missile.speed = 2

	add_child(missile)
