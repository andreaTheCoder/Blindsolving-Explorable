extends Node2D

# button references
@export var start_button: Button
#@onready var settings_button: Button = $CanvasLayer/VB/SettingsButton
@export var credits_button: Button
#@onready var settings_menu: CanvasLayer = $Settings
@export var credits: CanvasLayer
@export var settings: CanvasLayer

func _button_pressed(source: BaseButton) -> void:
	match source:
		start_button:
			SceneManager.change_scene_to(Global.TUTORIAL)
		#settings_button:
		#	settings_menu.show()
		credits_button:
			credits.show()
			


func _on_settings_button_pressed() -> void:
	settings.visible = not settings.visible
