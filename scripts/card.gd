extends Control

class_name Card

@export var label: Label
@export var color_rect: ColorRect
@export var self_position : int

func _ready() -> void:
	if self_position == 0:
		color_rect.color = Color.CORNFLOWER_BLUE


func _on_color_rect_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and not self_position == 0:
		EventBus.emit_signal("Card_Switch", self_position)
