class_name Card_Resource
extends Resource

var suit: String
var rank_value: int
var rank_name: String
var texture_path: String

func _init(s: String, rv: int, rn: String, tp: String) -> void:
	suit = s
	rank_value = rv
	rank_name = rn
	texture_path = tp
