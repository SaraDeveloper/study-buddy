extends Node
## Finished study sessions per day, kept on this device only.

const PATH := "user://study_log.cfg"
const VERSION := 1

var _file := ConfigFile.new()


func _ready() -> void:
	var error := _file.load(PATH)
	if error != OK and error != ERR_FILE_NOT_FOUND:
		push_error("Could not read the study log: %s" % error_string(error))
		# Keep the unreadable file instead of overwriting it.
		DirAccess.rename_absolute(PATH, PATH + ".broken")


func add_session(minutes: int) -> void:
	var day := _today()
	_file.set_value("meta", "version", VERSION)
	_file.set_value(day, "sessions", get_sessions_today() + 1)
	_file.set_value(day, "minutes", int(_file.get_value(day, "minutes", 0)) + minutes)
	if DemoRun.is_requested():
		return
	var error := _file.save(PATH)
	if error != OK:
		push_error("Could not save the study log: %s" % error_string(error))


func get_sessions_today() -> int:
	return int(_file.get_value(_today(), "sessions", 0))


func _today() -> String:
	return Time.get_date_string_from_system()
