class_name Buddy
extends CanvasGroup
## The paper-puppet buddy. A CanvasGroup, so it fades as one picture (self_modulate). Its origin is on the floor at the front paws.

enum State { WAITING, STUDYING, PAUSED, BREAK }

## Room the puppet needs, including the tail and the book.
const BOUNDS := Vector2(230, 214)
## How far the tail and the book reach below the origin.
const FEET_ROOM := 13.0
const BLEND_TIME := 0.35

@export var look: BuddyLook
@export var activities: Array[BreakActivity] = []

var state: State = State.WAITING
var _activity_index: int = 0

@onready var _rig: Node2D = $Rig
@onready var _player: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	_player.add_animation_library(&"", BuddyAnimations.build())
	apply_look(look)


func apply_look(new_look: BuddyLook) -> void:
	look = new_look
	_place($Rig/Tail, look.tail)
	_place($Rig/Body, look.body)
	_place($Rig/Book, look.book)
	_draw_chin_shadow()
	_update_pose()


func set_state(new_state: State) -> void:
	if new_state == state:
		return
	if new_state == State.BREAK and state != State.PAUSED:
		_activity_index = randi() % activities.size()
	state = new_state
	_update_pose()


## A tap switches the break activity; at other times it is a small friendly hop.
func react_to_tap() -> void:
	if state == State.BREAK:
		_activity_index = (_activity_index + 1) % activities.size()
		_update_pose()
	var tween := create_tween().set_trans(Tween.TRANS_QUAD)
	tween.tween_property(_rig, ^"scale", Vector2(1.05, 0.94), 0.08)
	tween.tween_property(_rig, ^"scale", Vector2(0.97, 1.05), 0.1)
	tween.tween_property(_rig, ^"scale", Vector2.ONE, 0.14)


## Fades the whole buddy as one picture. A fully visible buddy is drawn without grouping,
## because the group makes its edges slightly rough.
func set_alpha(alpha: float) -> void:
	self_modulate.a = alpha
	if alpha < 1.0:
		fit_margin = fit_margin  # Turns grouping back on.
	else:
		RenderingServer.canvas_item_set_canvas_group_mode(
			get_canvas_item(), RenderingServer.CANVAS_GROUP_MODE_DISABLED
		)
		# The renderer leaves the group's last rectangle behind, seen as a white box.
		RenderingServer.canvas_item_clear(get_canvas_item())


func get_animation() -> StringName:
	return _player.current_animation


func _update_pose() -> void:
	match state:
		State.WAITING:
			_show_pose(&"sit", BuddyLook.Face.HAPPY)
		State.STUDYING:
			_show_pose(&"study", BuddyLook.Face.FOCUSED)
		State.PAUSED:
			_show_pose(&"sit", BuddyLook.Face.SLEEPY)
		State.BREAK:
			var activity := activities[_activity_index]
			_show_pose(activity.animation, activity.face)


func _show_pose(animation: StringName, face: BuddyLook.Face) -> void:
	_player.play(animation, BLEND_TIME)
	_place($Rig/Head, look.get_head(face))
	($Rig/Book as Node2D).visible = state == State.STUDYING


func _place(joint: Node2D, piece: BuddyPiece) -> void:
	joint.position = piece.position
	var region := Rect2(Vector2.ZERO, piece.texture.get_size())
	if piece.crop:
		var image := piece.texture.get_image()
		if image != null and image.get_used_rect().has_area():
			region = Rect2(image.get_used_rect())
	var sprite := joint.get_node(^"Pose/Sprite") as Sprite2D
	sprite.texture = piece.texture
	sprite.region_enabled = true
	sprite.region_rect = region
	sprite.centered = false
	sprite.offset = -piece.pivot * region.size
	sprite.scale = Vector2.ONE * (piece.width / region.size.x)


func _draw_chin_shadow() -> void:
	var points := PackedVector2Array()
	for i: int in 24:
		points.append(
			look.chin_shadow.get_center() + Vector2.from_angle(TAU * i / 24.0) * look.chin_shadow.size / 2.0
		)
	($Rig/ChinShadow as Polygon2D).polygon = points
