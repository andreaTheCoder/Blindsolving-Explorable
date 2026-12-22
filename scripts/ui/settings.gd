extends CanvasLayer

@onready var back_button: Button = $Panel/MarginContainer/VB/BackButton

#func _ready() -> void:
#	hide()

func _on_music_slider_value_changed(value: float) -> void:
	var index : int = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_volume_db(index, linear_to_db(value))
func _on_sfx_slider_value_changed(value: float) -> void:
	var index : int = AudioServer.get_bus_index("SFX")
	AudioServer.set_bus_volume_db(index, linear_to_db(value))


func _on_back_button_pressed() -> void:
	hide()


func _on_swap_option_type_item_selected(index: int) -> void:
	Global.card_swap_type = index
	EventBus.Swap_Type_Changed.emit()
