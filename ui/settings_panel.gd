class_name SettingsPanel
extends Control

signal closed

const CORNERS: Array[String] = [
	"CORNER_TOP_LEFT", "CORNER_TOP_RIGHT", "CORNER_BOTTOM_LEFT", "CORNER_BOTTOM_RIGHT",
]

@onready var _study: NumberStepper = %StudyStepper
@onready var _short_break: NumberStepper = %ShortBreakStepper
@onready var _long_break: NumberStepper = %LongBreakStepper
@onready var _sound: CheckButton = %SoundButton
@onready var _start_in_corner: CheckButton = %StartInCornerButton
@onready var _corner_row: Control = %CornerRow
@onready var _corner: OptionButton = %CornerOption
@onready var _corner_options: Control = %CornerOptions
@onready var _size: NumberStepper = %SizeStepper
@onready var _visibility: NumberStepper = %VisibilityStepper
@onready var _move_away: CheckButton = %MoveAwayButton
@onready var _done: Button = %DoneButton


func _ready() -> void:
	for text: String in CORNERS:
		_corner.add_item(text)
	_done.pressed.connect(close)


func _unhandled_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed(&"ui_cancel"):
		close()
		get_viewport().set_input_as_handled()


func set_corner_available(available: bool) -> void:
	_corner_row.visible = available
	_corner_options.visible = available
	_start_in_corner.visible = available


func open() -> void:
	_study.value = AppSettings.timer.study_minutes
	_short_break.value = AppSettings.timer.short_break_minutes
	_long_break.value = AppSettings.timer.long_break_minutes
	_sound.button_pressed = AppSettings.sound_on
	_start_in_corner.button_pressed = AppSettings.start_in_corner
	_corner.selected = AppSettings.corner
	_size.value = AppSettings.buddy_size
	_visibility.value = AppSettings.buddy_visibility
	_move_away.button_pressed = AppSettings.move_away
	show()
	_done.grab_focus(true)


func close() -> void:
	AppSettings.timer.study_minutes = _study.value
	AppSettings.timer.short_break_minutes = _short_break.value
	AppSettings.timer.long_break_minutes = _long_break.value
	AppSettings.sound_on = _sound.button_pressed
	AppSettings.start_in_corner = _start_in_corner.button_pressed
	AppSettings.corner = _corner.selected as AppSettings.ScreenCorner
	AppSettings.buddy_size = _size.value
	AppSettings.buddy_visibility = _visibility.value
	AppSettings.move_away = _move_away.button_pressed
	AppSettings.save()
	hide()
	closed.emit()
