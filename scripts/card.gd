extends Control

@export_range(1,5,1) var number : int
@export var label: Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.text = str(number)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
