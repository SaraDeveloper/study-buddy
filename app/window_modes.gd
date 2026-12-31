class_name WindowModes
extends Node
## Switches the app window between a normal window and a small see-through one that stays
## on top in a corner of the screen.

const WINDOW_SIZE := Vector2i(480, 720)
## Space to the screen edge at the sides and the top. At the bottom the buddy sits on the
## taskbar.
const MARGIN := 8

var in_corner: bool = false
var _corner_size := Vector2i(300, 300)
var _click_area: PackedVector2Array = []


static func can_use_corner() -> bool:
	return (
		OS.has_feature("pc")
		and DisplayServer.has_feature(DisplayServer.FEATURE_WINDOW_TRANSPARENCY)
	)


func show_corner(corner: int, view_size: Vector2i) -> void:
	_corner_size = view_size
	var window := get_window()
	if not in_corner:
		# Only when switching: setting these again would take the keyboard from other apps.
		in_corner = true
		window.mode = Window.MODE_WINDOWED
		window.min_size = Vector2i.ZERO
		window.borderless = true
		window.always_on_top = true
		window.transparent = true
		window.transparent_bg = true
	window.content_scale_size = _corner_size
	window.size = _scaled(_corner_size)
	snap_to(corner)
	_apply_click_area()


func show_window() -> void:
	in_corner = false
	var window := get_window()
	if not OS.has_feature("pc"):
		return  # Tablets always fill the screen.
	window.mouse_passthrough_polygon = PackedVector2Array()
	window.transparent = false
	window.transparent_bg = false
	window.always_on_top = false
	window.borderless = false
	window.content_scale_size = WINDOW_SIZE
	var area := DisplayServer.screen_get_usable_rect(window.current_screen)
	if not area.has_area():
		return  # No real screen, as in the automatic tests.
	var size := _scaled(WINDOW_SIZE).min(area.size - Vector2i(20, 60))
	window.min_size = _scaled(Vector2i(320, 480)).min(size)
	window.size = size
	window.position = area.position + (area.size - size) / 2


func snap_to(corner: int) -> void:
	var window := get_window()
	var area := DisplayServer.screen_get_usable_rect(window.current_screen)
	area = area.grow_individual(-MARGIN, -MARGIN, -MARGIN, 0)
	var free := area.size - window.size
	var right := corner == AppSettings.ScreenCorner.TOP_RIGHT or corner == AppSettings.ScreenCorner.BOTTOM_RIGHT
	var bottom := (
		corner == AppSettings.ScreenCorner.BOTTOM_LEFT or corner == AppSettings.ScreenCorner.BOTTOM_RIGHT
	)
	window.position = area.position + Vector2i(free.x if right else 0, free.y if bottom else 0)


func get_nearest_corner() -> int:
	var window := get_window()
	var area := DisplayServer.screen_get_usable_rect(window.current_screen)
	var offset := window.position + window.size / 2 - area.get_center()
	return (1 if offset.x > 0 else 0) + (2 if offset.y > 0 else 0)


## Clicks outside this outline (in corner view coordinates) reach the window underneath.
func set_click_area(outline: PackedVector2Array) -> void:
	_click_area = outline
	if in_corner:
		_apply_click_area()


func _apply_click_area() -> void:
	var window := get_window()
	var factor := Vector2(window.size) / Vector2(_corner_size)
	var outline := PackedVector2Array()
	for point: Vector2 in _click_area:
		outline.append(point * factor)
	window.mouse_passthrough_polygon = outline


func _scaled(size: Vector2i) -> Vector2i:
	var factor := DisplayServer.screen_get_scale(get_window().current_screen)
	if OS.has_feature("windows"):
		factor = DisplayServer.screen_get_dpi(get_window().current_screen) / 96.0
	return Vector2i(Vector2(size) * clampf(factor, 1.0, 4.0))
