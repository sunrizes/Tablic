extends Node

func _ready() -> void:
	init_cards()

var card_suits: Array[String] = [
	"Clubs",
	"Diamonds",
	"Hearts",
	"Spades"
]

var card_ranks: Dictionary[String, int] = {
	"Ace" : 1,
	"2": 2,
	"3": 3,
	"4": 4,
	"5": 5,
	"6": 6,
	"7": 7,
	"8": 8,
	"9": 9,
	"10": 10,
	"Jack": 12,
	"Queen": 13,
	"King": 14
}

var cards: Array[Card_Resource]

#region Get/Set

func get_cards() -> Array[Card_Resource]:
	return cards

func get_card_from_index(index: int) -> Card_Resource:
	return cards[index]

#endregion

func init_cards() -> void:
	for suit in card_suits:
		for rank in card_ranks:
			var rank_value = card_ranks[rank]
			var texture_path = str("res://resources/card_textures/%s_%s.png" % [suit.to_lower(), rank.to_lower()])
			
			var card: Card_Resource = Card_Resource.new(suit, rank_value, rank, texture_path)
			
			cards.append(card)
