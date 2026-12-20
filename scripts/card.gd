extends Control

class_name Card

@export var self_number : int
@export var label: Label
@export var color_rect: ColorRect
@export var current_position : int
@export var position_one : int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.text = str(self_number)
	EventBus.Card_Switch.connect(change_card_selection)
	if current_position == 0:
		color_rect.color = Color.TURQUOISE


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_color_rect_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		change_highlight()

func change_highlight()->void:
	if current_position == 0:
		pass
	elif color_rect.color == Color.WHITE:
		EventBus.emit_signal("Card_Switch", self_number, "selection")
	elif color_rect.color == Color.CHARTREUSE:
		color_rect.color = Color.WHITE
		EventBus.emit_signal("Card_Switch", self_number, "confirmation")
	else:
		color_rect.color = Color.WHITE

func change_card_selection(card_num : int, type : String) -> void:
	if type == "selection":
		if current_position == 0:
			pass
		elif self_number == card_num:
			color_rect.color = Color.CHARTREUSE
		else:
			color_rect.color = Color.WHITE
	elif type == "confirmation":
		if current_position == 0:
			self_number = card_num
			label.text = str(self_number)
		elif self_number == card_num:
			self_number = position_one
			label.text = str(self_number)
			pass
