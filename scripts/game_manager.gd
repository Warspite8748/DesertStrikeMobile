extends Node2D

# Desert Strike Mobile - Core Prototype
# Tug-of-war: build buildings to spawn AI units that fight across the map

@onready var minerals_label: Label = $UI/MineralsLabel
@onready var units_container: Node2D = $Units

var minerals: int = 200
var income_rate: float = 5.0  # minerals per second base
var gas_level: int = 0
var income_paused: bool = false
var pause_timer: float = 0.0

var wave_timer: float = 0.0
const WAVE_INTERVAL: float = 15.0

var player_buildings: Array = []  # list of unit types to spawn
var enemy_buildings: Array = ["Marine", "Marine", "Marauder"]  # simple AI composition

func _ready():
	update_ui()
	# Start with some buildings for player to test
	player_buildings = ["Marine", "Marine"]

func _process(delta):
	# Income
	if not income_paused:
		minerals += int(income_rate * (1.0 + gas_level * 0.1) * delta)
		update_ui()
	else:
		pause_timer -= delta
		if pause_timer <= 0:
			income_paused = false

	# Wave spawning
	wave_timer += delta
	if wave_timer >= WAVE_INTERVAL:
		wave_timer = 0.0
		spawn_wave(true)   # player
		spawn_wave(false)  # enemy

func update_ui():
	minerals_label.text = "Minerals: %d | Gas: %d" % [minerals, gas_level]

func spawn_wave(is_player: bool):
	var composition = player_buildings if is_player else enemy_buildings
	var start_y = 600 if is_player else 120
	var direction = -1 if is_player else 1  # player moves up (negative y)

	for unit_type in composition:
		var unit = create_unit(unit_type, is_player)
		unit.position = Vector2(randf_range(400, 880), start_y)
		units_container.add_child(unit)

func create_unit(type: String, is_player: bool) -> Node2D:
	var unit = Node2D.new()
	unit.set_script(load("res://scripts/unit.gd"))
	unit.unit_type = type
	unit.is_player = is_player
	unit.hp = 50 if type == "Marine" else 80
	unit.damage = 10 if type == "Marine" else 15
	return unit

func build_gas():
	if minerals >= 100 and gas_level < 6:
		minerals -= 100
		gas_level += 1
		income_paused = true
		pause_timer = 10.0 + gas_level * 5.0  # longer pause for higher gas
		update_ui()

func add_building(unit_type: String):
	if minerals >= 50:
		minerals -= 50
		player_buildings.append(unit_type)
		update_ui()
