extends Node

@export var card_scene: PackedScene

@export var player_hand: HBoxContainer

var deck: Array[Card_Resource] = Global.cards

func _ready() -> void:
	if !deck.is_empty():
		for card in range(6):
			var rand_index = randi_range(0, len(deck) - 1)
			var new_card = deck[rand_index]
			var card_instance: Card = card_scene.instantiate()
			card_instance.card_resource = new_card
			player_hand.add_child(card_instance)
			print(new_card.rank_name + " of " + new_card.suit)
			deck.pop_at(rand_index)
