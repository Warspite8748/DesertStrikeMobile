extends CanvasLayer

# Simple touch/click UI for building units and gas

var game: Node

func _ready():
	game = get_parent()

	# Create buttons programmatically for prototype
	var vbox = VBoxContainer.new()
	vbox.position = Vector2(20, 100)
	add_child(vbox)

	add_button(vbox, "Build Marine (50)", "Marine")
	add_button(vbox, "Build Marauder (80)", "Marauder")
	add_button(vbox, "Build Gas (100)", "GAS")

func add_button(parent: Node, text: String, action: String):
	var btn = Button.new()
	btn.text = text
	btn.pressed.connect(func(): on_button(action))
	parent.add_child(btn)

func on_button(action: String):
	if action == "GAS":
		game.build_gas()
	else:
		game.add_building(action)
