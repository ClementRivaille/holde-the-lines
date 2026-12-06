extends NinePatchRect
class_name MoneyScreen

@onready var amount: Label = $Amount
@onready var update_timer: Timer = $UpdateTimer
@onready var diff_anchor_gain: Control = $DiffAnchorGain
@onready var diff_anchor_cost: Control = $DiffAnchorCost

@export var nb_digits := 4
@export var money_diff_prefab: PackedScene = preload("res://prefabs/money_diff.tscn")
@export var fast_diff_threshold := 15
@export var fast_diff_duration := 0.5

var displayed_value: int = 0

var _tween: Tween = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_timer.timeout.connect(on_update_display)
	GameStoreInstance.money_updated.connect(on_money_updated)
	GameStoreInstance.game_started.connect(on_game_start)
	GameStoreInstance.game_reset.connect(on_game_start)

	visible = false

func on_game_start():
	init_value()
	visible = true

func init_value():
	displayed_value = GameStoreInstance.money
	amount.text = write_value(displayed_value)

func write_value(value: int) -> String:
	var text := ""
	for n in nb_digits:
		var modulo := value % 10**(nb_digits - n)
		var digit := modulo / 10**(nb_digits - n - 1)
		text += "%s"%digit

	return text

func on_money_updated(_money: int, diff: int):
	var money_diff: MoneyDiff = money_diff_prefab.instantiate()
	money_diff.set_value(diff)

	var diff_anchor := diff_anchor_gain if diff > 0 else diff_anchor_cost
	if diff_anchor.get_children().size() > 0:
		await get_tree().create_timer(0.4).timeout
	diff_anchor.add_child(money_diff)

	if (abs(diff) < fast_diff_threshold):
		on_update_display()
	else:
		tween_display()

	await money_diff.done
	money_diff.queue_free()

func on_update_display():
	if displayed_value == GameStoreInstance.money || _tween != null: return

	displayed_value += 1 if displayed_value < GameStoreInstance.money else -1
	amount.text = write_value(displayed_value)

	if displayed_value != GameStoreInstance.money:
		update_timer.start()

func tween_display():
	if _tween != null:
		_tween.stop()

	var from := displayed_value
	var to = GameStoreInstance.money
	_tween = create_tween()
	_tween.tween_method(update_display_with, from, to, fast_diff_duration)
	_tween.set_trans(Tween.TRANS_LINEAR)

	_tween = null

func update_display_with(value: int):
	displayed_value = value
	amount.text = write_value(displayed_value)
