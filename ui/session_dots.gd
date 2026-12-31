class_name SessionDots
extends Control
## One dot per study session until the long break.

const RADIUS := 7.0
const GAP := 26.0
const FILLED := Color("f4a259")
const EMPTY := Color("e6d5bd")

var _done: int = 0
var _total: int = 4


func show_progress(done: int, total: int) -> void:
	_done = done
	_total = total
	queue_redraw()


func _draw() -> void:
	var start := size / 2.0 - Vector2(GAP * (_total - 1) / 2.0, 0.0)
	for i: int in _total:
		var center := start + Vector2(GAP * i, 0.0)
		draw_circle(center, RADIUS, FILLED if i < _done else EMPTY, true, -1.0, true)
