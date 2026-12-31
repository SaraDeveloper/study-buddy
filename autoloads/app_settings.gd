extends Node
## The student's settings, kept on this device only.

signal changed

enum ScreenCorner { TOP_LEFT, TOP_RIGHT, BOTTOM_LEFT, BOTTOM_RIGHT }

const PATH := "user://settings.cfg"
const VERSION := 1

var timer := TimerSettings.new()
var sound_on: bool = true
var corner: ScreenCorner = ScreenCorner.BOTTOM_RIGHT
var start_in_corner: bool = false
## Percentages for the buddy in the corner.
var buddy_size: int = 100
var buddy_visibility: int = 100
## Run to another corner when the mouse comes, unless Alt is held. Otherwise only fade.
var move_away: bool = true


func _ready() -> void:
	var file := ConfigFile.new()
	if file.load(PATH) != OK:
		return  # First start.
	timer.study_minutes = _read_int(file, "timer", "study", 25, 1, 120)
	timer.short_break_minutes = _read_int(file, "timer", "short_break", 5, 1, 60)
	timer.long_break_minutes = _read_int(file, "timer", "long_break", 15, 1, 60)
	sound_on = bool(file.get_value("app", "sound", true))
	start_in_corner = bool(file.get_value("app", "start_in_corner", false))
	buddy_size = _read_int(file, "app", "buddy_size", 100, 50, 200)
	buddy_visibility = _read_int(file, "app", "buddy_visibility", 100, 30, 100)
	move_away = bool(file.get_value("app", "move_away", true))
	corner = _read_int(file, "app", "corner", ScreenCorner.BOTTOM_RIGHT, 0, 3) as ScreenCorner


static func is_on_left(which: ScreenCorner) -> bool:
	return which == ScreenCorner.TOP_LEFT or which == ScreenCorner.BOTTOM_LEFT


## Call after changing any value.
func save() -> void:
	changed.emit()
	if DemoRun.is_requested():
		return
	var file := ConfigFile.new()
	file.set_value("meta", "version", VERSION)
	file.set_value("timer", "study", timer.study_minutes)
	file.set_value("timer", "short_break", timer.short_break_minutes)
	file.set_value("timer", "long_break", timer.long_break_minutes)
	file.set_value("app", "sound", sound_on)
	file.set_value("app", "start_in_corner", start_in_corner)
	file.set_value("app", "corner", int(corner))
	file.set_value("app", "buddy_size", buddy_size)
	file.set_value("app", "buddy_visibility", buddy_visibility)
	file.set_value("app", "move_away", move_away)
	var error := file.save(PATH)
	if error != OK:
		push_error("Could not save settings: %s" % error_string(error))


func _read_int(
	file: ConfigFile, section: String, key: String, default: int, low: int, high: int
) -> int:
	var value: Variant = file.get_value(section, key, default)
	return clampi(value, low, high) if value is int else default
