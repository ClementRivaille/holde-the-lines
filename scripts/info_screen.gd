extends Panel
class_name InfoScreen

@export_multiline var weak_tooltip: String
@export_multiline var standard_tooltip: String
@export_multiline var strong_tooltip: String
@export_multiline var gold_tooltip: String
@export_multiline var shield_tooltip: String
@export_multiline var city_tooltip: String

@onready var tooltips: Label = $Tooltips
@onready var type_texts: Dictionary[BlockProperties.BlockType, String] = {
	BlockProperties.BlockType.WEAK: weak_tooltip,
	BlockProperties.BlockType.STANDARD: standard_tooltip,
	BlockProperties.BlockType.STRONG: strong_tooltip,
	BlockProperties.BlockType.GOLD: gold_tooltip,
	BlockProperties.BlockType.SHIELD: shield_tooltip
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	tooltips.text = ""
	GameStoreInstance.game_started.connect(on_start)
	TooltipStore.block_hover.connect(on_hover_block)
	TooltipStore.hover_end.connect(hide_tooltip)
	TooltipStore.city_hover.connect(on_hover_city)
	TooltipStore.exit_city.connect(hide_tooltip)

func on_start():
	visible = true

func on_hover_block(block_type: BlockProperties.BlockType):
	tooltips.text = type_texts[block_type]

func hide_tooltip():
	tooltips.text = ""

func on_hover_city():
	tooltips.text = city_tooltip
