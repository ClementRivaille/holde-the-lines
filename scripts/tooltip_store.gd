extends Node
class_name TooltipState

signal block_hover(block: BlockProperties.BlockType)
signal hover_end
signal city_hover
signal exit_city

var _stack: Array[BlockProperties.BlockType]

func hover_block(type: BlockProperties.BlockType):
	_stack.append(type)
	if _stack.size() == 1 || type != _stack[-2]:
		block_hover.emit(type)

func cursor_leave():
	if _stack.size() == 0: return
	_stack.remove_at(0)
	if _stack.size() == 0:
		hover_end.emit()

func hover_city():
	city_hover.emit()

func leave_city():
	exit_city.emit()

func clear():
	_stack.clear()
	hover_end.emit()
