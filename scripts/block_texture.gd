extends TextureRect
class_name BlockTexture

@export var unplaceable_opacity: float = 0.5
@export var plaecable_opacity: float = 1.0

@export var standardTexture: Texture2D
@export var weakTexture: Texture2D
@export var strongTexture: Texture2D
@export var goldTexture: Texture2D
@export var shieldTexture: Texture2D

var _type: BlockProperties.BlockType = BlockProperties.BlockType.STANDARD
var block_id: int = -1

func _ready() -> void:
	mouse_entered.connect(on_hover)
	mouse_exited.connect(on_mouse_exit)

func set_placeable(placeable: bool):
	modulate = Color(Color.WHITE, plaecable_opacity if placeable else unplaceable_opacity)

func set_type(value: BlockProperties.BlockType):
	_type = value
	texture = {
		BlockProperties.BlockType.STANDARD: standardTexture,
		BlockProperties.BlockType.WEAK: weakTexture,
		BlockProperties.BlockType.STRONG: strongTexture,
		BlockProperties.BlockType.GOLD: goldTexture,
		BlockProperties.BlockType.SHIELD: shieldTexture
	}[_type]

func set_grabbed(grabbed: bool):
	mouse_filter = Control.MOUSE_FILTER_IGNORE if grabbed else Control.MOUSE_FILTER_PASS

func on_hover():
	TooltipStore.hover_block(_type)

func on_mouse_exit():
	TooltipStore.cursor_leave()
