extends Resource
class_name WaveDifficulty

@export var wave := 0
@export_range(0.0, 1.0, 0.05) var min_meteorite_strength := 0.0
@export_range(0.0, 1.0, 0.05) var max_meteorite_strength := 1.0
@export_range(0.0, 1.0, 0.05) var break_through_chances := 0.0
