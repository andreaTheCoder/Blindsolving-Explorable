extends Control

class_name Card
@export_range(1,5,1) var number : int
@export var label: Label
@export var color_rect: ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.text = str(number)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_color_rect_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		change_highlight()

func change_highlight()->void:
	if color_rect.color == Color.WHITE:
		color_rect.color = Color.CHARTREUSE
	else:
		color_rect.color = Color.WHITE
