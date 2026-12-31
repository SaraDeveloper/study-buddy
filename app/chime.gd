class_name Chime
extends AudioStreamPlayer
## Two soft bell notes, made in code. Rising for a break, falling for back to work.

const RATE := 22050
const NOTE_GAP := 0.28

var _to_break: AudioStreamWAV = _build(523.25, 783.99)
var _to_study: AudioStreamWAV = _build(659.25, 523.25)


func ring(break_starts: bool) -> void:
	stream = _to_break if break_starts else _to_study
	play()


static func _build(first_hz: float, second_hz: float) -> AudioStreamWAV:
	var count := int(RATE * 1.6)
	var data := PackedByteArray()
	data.resize(count * 2)
	for i: int in count:
		var t := float(i) / RATE
		var value := _bell(t, first_hz) + _bell(t - NOTE_GAP, second_hz)
		data.encode_s16(i * 2, int(clampf(value * 0.22, -1.0, 1.0) * 32767.0))
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = RATE
	wav.data = data
	return wav


static func _bell(t: float, hz: float) -> float:
	if t < 0.0:
		return 0.0
	var fade := minf(t / 0.01, 1.0) * exp(-4.0 * t)
	return fade * (sin(TAU * hz * t) + 0.3 * sin(TAU * hz * 2.0 * t))
