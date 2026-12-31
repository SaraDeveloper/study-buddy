extends SceneTree
## godot --headless --path . --script res://tests/test_runner.gd

const SUITES: Array[String] = [
	"res://tests/test_pomodoro_session.gd",
	"res://tests/test_buddy.gd",
	"res://tests/test_controls.gd",
]

var passed := 0
var failed := 0


func _initialize() -> void:
	await process_frame
	for path: String in SUITES:
		var suite: RefCounted = (load(path) as GDScript).new(self)
		for method: Dictionary in suite.get_method_list():
			var test: String = method.name
			if test.begins_with("test_") and suite.call(test) != true:
				failed += 1
				push_error("FAIL %s: did not finish (runtime error?)" % test)
	await process_frame
	print("Results: %d passed, %d failed" % [passed, failed])
	quit(1 if failed > 0 or passed == 0 else 0)


func check(actual: Variant, expected: Variant, label: String) -> void:
	if actual == expected:
		passed += 1
	else:
		failed += 1
		push_error("FAIL %s: expected %s, got %s" % [label, expected, actual])
