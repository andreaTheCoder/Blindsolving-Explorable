extends Control

class_name Card

#@export var self_number : int
@export var label: Label
@export var color_rect: ColorRect
@export var self_position : int
@export var position_one : int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#label.text = str(self_number)
	#EventBus.Card_Switch.connect(change_card_selection)
	if self_position == 0:
		color_rect.color = Color.TURQUOISE


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_color_rect_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and not self_position == 0:
		EventBus.emit_signal("Card_Switch", self_position)
