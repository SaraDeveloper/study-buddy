class_name NumberStepper
extends HBoxContainer
## A number with big minus and plus buttons, easy to hit with a finger.

@export var min_value: int = 1
@export var max_value: int = 60
@export var step: int = 1
@export var suffix: String = ""

var value: int = 1:
	set(new_value):
		value = clampi(new_value, min_value, max_value)
		_label.text = str(value) + suffix
		_minus.disabled = value <= min_value
		_plus.disabled = value >= max_value

var _minus := _make_button("−")
var _plus := _make_button("+")
var _label := Label.new()


func _init() -> void:
	_label.custom_minimum_size.x = 58.0
	_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(_minus)
	add_child(_label)
	add_child(_plus)
	_minus.pressed.connect(func() -> void: value -= step)
	_plus.pressed.connect(func() -> void: value += step)


static func _make_button(text: String) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(48, 48)
	button.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_DISABLED
	return button
