class_name BuddyAnimations
extends RefCounted
## Builds the puppet's animations. Every animation sets every track, so nothing from the
## previous pose is left behind. Values are offsets from the resting pose of the look.

const REST: Dictionary[String, Variant] = {
	"Rig/Tail/Pose:rotation": 0.0,
	"Rig/Body/Pose:scale": Vector2.ONE,
	"Rig/Head/Pose:position": Vector2.ZERO,
	"Rig/Head/Pose:rotation": 0.0,
}


static func build() -> AnimationLibrary:
	var library := AnimationLibrary.new()
	library.add_animation(&"sit", _make(4.0, {
		"Rig/Tail/Pose:rotation": [0.0, 0.1, 0.0],
		"Rig/Body/Pose:scale": [Vector2.ONE, Vector2(1.01, 1.015), Vector2.ONE],
		"Rig/Head/Pose:position": [Vector2.ZERO, Vector2(0, -1.5), Vector2.ZERO],
		"Rig/Head/Pose:rotation": [0.0, 0.03, 0.0, -0.03, 0.0],
	}))
	library.add_animation(&"study", _make(6.0, {
		"Rig/Tail/Pose:rotation": [0.0, 0.05, 0.0],
		"Rig/Body/Pose:scale": [Vector2.ONE, Vector2(1.01, 1.012), Vector2.ONE, Vector2(1.01, 1.012), Vector2.ONE],
		"Rig/Head/Pose:position": [Vector2(2, 3), Vector2(3, 4), Vector2(2, 3)],
		# The head follows the lines of the book.
		"Rig/Head/Pose:rotation": [0.09, 0.14, 0.09, 0.14, 0.09],
	}))
	library.add_animation(&"relax", _make(5.0, {
		"Rig/Tail/Pose:rotation": [0.0, 0.2, 0.0, 0.2, 0.0],
		"Rig/Body/Pose:scale": [Vector2.ONE, Vector2(1.01, 1.015), Vector2.ONE],
		"Rig/Head/Pose:rotation": [-0.12, 0.14, -0.12],
	}))
	library.add_animation(&"nap", _make(5.0, {
		"Rig/Body/Pose:scale": [Vector2.ONE, Vector2(1.02, 1.03), Vector2.ONE],
		"Rig/Head/Pose:position": [Vector2(1, 5), Vector2(1, 1), Vector2(1, 5)],
		"Rig/Head/Pose:rotation": [0.16, 0.12, 0.16],
	}))
	return library


## Evenly spaced keys for each track, looping; tracks not listed rest.
static func _make(length: float, moves: Dictionary) -> Animation:
	var animation := Animation.new()
	animation.length = length
	animation.loop_mode = Animation.LOOP_LINEAR
	for path: String in REST:
		var keys: Array = moves.get(path, [REST[path]])
		var track := animation.add_track(Animation.TYPE_VALUE)
		animation.track_set_path(track, NodePath(path))
		animation.track_set_interpolation_type(track, Animation.INTERPOLATION_CUBIC)
		for i: int in keys.size():
			var time := length * i / maxi(keys.size() - 1, 1)
			animation.track_insert_key(track, time, keys[i])
	return animation
