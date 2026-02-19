class_name Card
extends TextureRect

var card_resource: Card_Resource

var suit: String
var rank: int
var rank_name: String

var _is_on_field: bool = false

func _ready() -> void:
	suit = card_resource.suit
	rank = card_resource.rank_value
	rank_name = card_resource.rank_name
	texture = load(card_resource.texture_path)


func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MouseButton.MOUSE_BUTTON_LEFT and event.pressed:
			handle_card_click()

func handle_card_click() -> void:
	print(rank_name + " of " + suit)
