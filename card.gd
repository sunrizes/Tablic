class_name Card
extends TextureRect

var card_resource: Card_Resource

var suit: String
var rank: int
var rank_name: String

func _ready() -> void:
	suit = card_resource.suit
	rank = card_resource.rank_value
	rank_name = card_resource.rank_name
	texture = load(card_resource.texture_path)
