extends Control

class_name Card

@export var label: Label
@export var panel: PanelContainer
@export var self_position : int

func _ready() -> void:
	if self_position == 0:
		var style := panel.get_theme_stylebox("panel").duplicate()
		style.bg_color = Color.CORNFLOWER_BLUE
		panel.add_theme_stylebox_override("panel", style)


func _on_panel_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and not self_position == 0:
		EventBus.emit_signal("Card_Switch", self_position)
