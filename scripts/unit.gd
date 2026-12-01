extends Node2D

# Simple unit for Desert Strike prototype
# Moves towards enemy base and attacks nearby units

var unit_type: String = "Marine"
var is_player: bool = true
var hp: float = 50.0
var max_hp: float = 50.0
var damage: float = 10.0
var speed: float = 40.0
var attack_range: float = 80.0
var attack_cooldown: float = 0.0

var target: Node2D = null
var body: ColorRect

func _ready():
	body = ColorRect.new()
	body.size = Vector2(24, 24)
	body.position = Vector2(-12, -12)
	body.color = Color(0.2, 0.5, 1.0) if is_player else Color(1.0, 0.3, 0.2)
	add_child(body)

	# HP bar
	var hp_bar = ColorRect.new()
	hp_bar.size = Vector2(24, 4)
	hp_bar.position = Vector2(-12, -18)
	hp_bar.color = Color.GREEN
	hp_bar.name = "HPBar"
	add_child(hp_bar)

func _process(delta):
	if hp <= 0:
		queue_free()
		return

	attack_cooldown -= delta

	# Find target
	if not is_instance_valid(target) or target.hp <= 0:
		target = find_closest_enemy()

	if target and global_position.distance_to(target.global_position) <= attack_range:
		# Attack
		if attack_cooldown <= 0:
			target.take_damage(damage)
			attack_cooldown = 1.0
	else:
		# Move towards enemy base (or target)
		var move_dir = Vector2(0, -1) if is_player else Vector2(0, 1)
		if target:
			move_dir = (target.global_position - global_position).normalized()
		position += move_dir * speed * delta

	update_hp_bar()

func find_closest_enemy() -> Node2D:
	var closest = null
	var closest_dist = INF
	var units = get_parent().get_children()
	for u in units:
		if u == self or not u.has_method("take_damage"):
			continue
		if u.is_player == is_player:
			continue
		var dist = global_position.distance_to(u.global_position)
		if dist < closest_dist:
			closest_dist = dist
			closest = u
	return closest

func take_damage(amount: float):
	hp -= amount
	if hp <= 0:
		queue_free()

func update_hp_bar():
	var bar = get_node_or_null("HPBar")
	if bar:
		var ratio = clamp(hp / max_hp, 0, 1)
		bar.size.x = 24 * ratio
		bar.color = Color(1.0 - ratio, ratio, 0)
