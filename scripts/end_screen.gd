extends Control
class_name EndScreen

@onready var frame: NinePatchRect = $Frame
@onready var header: Label = $Content/Header
@onready var description: Label = $Content/Description
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var defeat_color: Color = Color.RED
@export var victory_color: Color = Color.BLUE

@export var defeat_header := "The city is destroyed!"
@export var victory_header := "The city is safe!"
@export_multiline var defeat_description := "Wave %s had the better of you"
@export_multiline var victory_description := "Congratulation! You survived all %s waves\nThank you for playing."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	animation_player.play("pop-in", -1, 0.0)

	GameStoreInstance.game_over.connect(on_game_over)

func on_game_over(victory: bool):
	frame.self_modulate = victory_color if victory else defeat_color
	header.text = victory_header if victory else defeat_header
	var wave_number := GameStoreInstance.wave_number + (0 if victory else 1)
	description.text = (victory_description if victory else defeat_description)%wave_number
	mouse_filter = Control.MOUSE_FILTER_STOP

	animation_player.play("pop-in")
	visible = true

func restart():
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	animation_player.play("pop-out")
	await animation_player.animation_finished
	GameStoreInstance.restart_game()
	visible = false
