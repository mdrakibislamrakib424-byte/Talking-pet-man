extends Node3D
## Phase 03 proxy pet built from primitives (blockout).
## Joint names mirror the planned skeleton (docs/17-rig-and-animation-spec.md) so the
## animation logic can move to the final rigged model later.
## Units: 1 unit = 1 metre. Face looks toward local +Z.

const BO = preload("res://scripts/core/blockout.gd")
const Palette = preload("res://scripts/core/palette.gd")

const EMOTIONS := {
	"happy": {"eye_open": 1.0, "brow": 0.0, "curve": 0.35, "mouth_open": 0.0, "tail_speed": 3.0, "tail_amp": 0.5, "bob_speed": 2.0, "bob_amp": 0.020, "head_pitch": 0.0},
	"sad": {"eye_open": 0.85, "brow": 0.40, "curve": -0.40, "mouth_open": 0.0, "tail_speed": 0.8, "tail_amp": 0.15, "bob_speed": 1.0, "bob_amp": 0.012, "head_pitch": 0.15},
	"sleepy": {"eye_open": 0.12, "brow": -0.05, "curve": 0.05, "mouth_open": 0.0, "tail_speed": 0.5, "tail_amp": 0.10, "bob_speed": 0.8, "bob_amp": 0.030, "head_pitch": 0.30},
	"hungry": {"eye_open": 1.0, "brow": 0.25, "curve": -0.15, "mouth_open": 0.25, "tail_speed": 1.2, "tail_amp": 0.20, "bob_speed": 1.5, "bob_amp": 0.015, "head_pitch": 0.05},
	"excited": {"eye_open": 1.15, "brow": -0.15, "curve": 0.55, "mouth_open": 0.55, "tail_speed": 9.0, "tail_amp": 0.70, "bob_speed": 5.0, "bob_amp": 0.035, "head_pitch": -0.05},
}

const TAIL_BASE_X := -0.6

var tap_body: StaticBody3D
var emotion: String = "happy"

var _hips: Node3D
var _spine: Node3D
var _head: Node3D
var _tail1: Node3D
var _eye_l: Node3D
var _eye_r: Node3D
var _brow_l: Node3D
var _brow_r: Node3D
var _mouth_l: Node3D
var _mouth_r: Node3D
var _mouth_open: Node3D

var _params: Dictionary = {}
var _target: Dictionary = {}
var _t: float = 0.0
var _blink: float = 1.0
var _talk: float = 0.0
var _blink_timer: float = 3.0
var _react_tween: Tween
var _talk_tween: Tween


func _ready() -> void:
	_build()
	_target = EMOTIONS["happy"].duplicate()
	_params = _target.duplicate()


func emotion_names() -> Array:
	return EMOTIONS.keys()


func set_emotion(emotion_name: String) -> void:
	if EMOTIONS.has(emotion_name):
		emotion = emotion_name
		_target = EMOTIONS[emotion_name].duplicate()


func react_tap() -> void:
	if _react_tween:
		_react_tween.kill()
	scale = Vector3.ONE
	_react_tween = create_tween()
	_react_tween.tween_property(self, "scale", Vector3(1.12, 0.88, 1.12), 0.07)
	_react_tween.tween_property(self, "scale", Vector3(0.94, 1.10, 0.94), 0.10)
	_react_tween.tween_property(self, "scale", Vector3.ONE, 0.12)
	talk(0.8)


func talk(duration: float) -> void:
	if _talk_tween:
		_talk_tween.kill()
	_talk_tween = create_tween()
	_talk_tween.set_loops(maxi(1, int(duration / 0.2)))
	_talk_tween.tween_property(self, "_talk", 0.8, 0.1)
	_talk_tween.tween_property(self, "_talk", 0.0, 0.1)


func _process(delta: float) -> void:
	_t += delta
	var k: float = 1.0 - exp(-8.0 * delta)
	for key in _params:
		_params[key] = lerpf(float(_params[key]), float(_target[key]), k)

	var bob: float = sin(_t * float(_params["bob_speed"])) * float(_params["bob_amp"])
	_hips.scale = Vector3(1.0 - bob * 0.5, 1.0 + bob, 1.0 - bob * 0.5)
	_head.rotation.x = float(_params["head_pitch"]) + sin(_t * 1.3) * 0.02
	_head.rotation.z = sin(_t * 0.9) * 0.03
	_tail1.rotation.z = sin(_t * float(_params["tail_speed"])) * float(_params["tail_amp"])

	var eye: float = clampf(float(_params["eye_open"]) * _blink, 0.04, 1.3)
	_eye_l.scale.y = eye
	_eye_r.scale.y = eye
	_brow_l.rotation.z = float(_params["brow"])
	_brow_r.rotation.z = -float(_params["brow"])
	var curve: float = float(_params["curve"])
	_mouth_l.rotation.z = PI / 2.0 - curve
	_mouth_r.rotation.z = PI / 2.0 + curve
	var open: float = clampf(float(_params["mouth_open"]) + _talk, 0.0, 1.0)
	_mouth_open.visible = open > 0.05
	_mouth_open.scale = Vector3(1.0, maxf(open, 0.02), 0.4)

	_blink_timer -= delta
	if _blink_timer <= 0.0:
		_blink_timer = randf_range(2.5, 5.0)
		var tw := create_tween()
		tw.tween_property(self, "_blink", 0.0, 0.06)
		tw.tween_property(self, "_blink", 1.0, 0.10)


func _build() -> void:
	# Body
	_hips = BO.joint(self, "Hips", Vector3(0, 0.28, 0))
	BO.part(_hips, "BodyMesh", BO.sphere(0.26), Palette.FUR, Vector3.ZERO, Vector3(1.0, 0.95, 0.9))
	BO.part(_hips, "Belly", BO.sphere(0.2), Palette.FUR_LIGHT, Vector3(0, -0.02, 0.12), Vector3(0.95, 1.0, 0.55))
	BO.part(_hips, "ChestMark", BO.sphere(0.04, 12), Palette.ACCENT_GOLD, Vector3(0, 0.05, 0.225), Vector3(1, 1, 0.4))

	# Legs (paws)
	for sx in [-1.0, 1.0]:
		for sz in [-1.0, 1.0]:
			var side: String = "L" if sx < 0.0 else "R"
			var fb: String = "F" if sz > 0.0 else "B"
			BO.part(_hips, "Leg%s%s" % [fb, side], BO.sphere(0.09, 12), Palette.FUR_LIGHT,
				Vector3(sx * 0.15, -0.19, sz * 0.10), Vector3(1, 1, 1.2))

	# Tail (cloud tip)
	_tail1 = BO.joint(_hips, "Tail1", Vector3(0, -0.05, -0.22))
	_tail1.rotation.x = TAIL_BASE_X
	BO.part(_tail1, "TailMesh", BO.capsule(0.06, 0.34), Palette.FUR, Vector3(0, 0.15, 0))
	var tail2 := BO.joint(_tail1, "Tail2", Vector3(0, 0.32, 0))
	BO.part(tail2, "TailTip", BO.sphere(0.085, 12), Palette.FUR_LIGHT)

	# Spine + head
	_spine = BO.joint(_hips, "Spine", Vector3(0, 0.22, 0))
	_head = BO.joint(_spine, "Head", Vector3(0, 0.16, 0.02))
	BO.part(_head, "HeadMesh", BO.sphere(0.30, 20), Palette.FUR, Vector3.ZERO, Vector3(1.08, 0.95, 1.0))

	# Ears
	for s in [-1.0, 1.0]:
		var ear_name: String = "EarL" if s < 0.0 else "EarR"
		var ear := BO.joint(_head, ear_name, Vector3(s * 0.2, 0.22, 0))
		ear.rotation.z = -s * 0.35
		BO.part(ear, "EarMesh", BO.cone(0.10, 0.22), Palette.FUR, Vector3(0, 0.09, 0))
		BO.part(ear, "EarInner", BO.cone(0.06, 0.15), Palette.ACCENT_PINK, Vector3(0, 0.07, 0.04))

	# Eyes
	_eye_l = _make_eye("EyeL", -1.0)
	_eye_r = _make_eye("EyeR", 1.0)

	# Brows
	_brow_l = BO.part(_head, "BrowL", BO.box(Vector3(0.08, 0.016, 0.016)), Palette.FUR_DARK, Vector3(-0.11, 0.125, 0.255))
	_brow_r = BO.part(_head, "BrowR", BO.box(Vector3(0.08, 0.016, 0.016)), Palette.FUR_DARK, Vector3(0.11, 0.125, 0.255))

	# Nose, cheeks
	BO.part(_head, "Nose", BO.sphere(0.03, 12), Palette.ACCENT_PINK_DARK, Vector3(0, -0.045, 0.295), Vector3(1, 0.8, 0.7))
	BO.part(_head, "CheekL", BO.sphere(0.05, 12), Palette.ACCENT_PINK, Vector3(-0.2, -0.06, 0.222), Vector3(1, 0.7, 0.4))
	BO.part(_head, "CheekR", BO.sphere(0.05, 12), Palette.ACCENT_PINK, Vector3(0.2, -0.06, 0.222), Vector3(1, 0.7, 0.4))

	# Mouth
	var mouth := BO.joint(_head, "Mouth", Vector3(0, -0.105, 0.282))
	_mouth_l = BO.part(mouth, "MouthL", BO.capsule(0.012, 0.07, 8), Palette.MOUTH, Vector3(-0.03, 0, 0))
	_mouth_r = BO.part(mouth, "MouthR", BO.capsule(0.012, 0.07, 8), Palette.MOUTH, Vector3(0.03, 0, 0))
	_mouth_open = BO.part(mouth, "MouthOpen", BO.sphere(0.045, 12), Palette.MOUTH_DARK, Vector3(0, -0.02, -0.005), Vector3(1, 0.02, 0.4))
	_mouth_open.visible = false

	# Tap collider (used by touch ray in main.gd)
	tap_body = StaticBody3D.new()
	tap_body.name = "TapBody"
	var shape := CollisionShape3D.new()
	var cap := CapsuleShape3D.new()
	cap.radius = 0.4
	cap.height = 1.1
	shape.shape = cap
	shape.position = Vector3(0, 0.55, 0)
	tap_body.add_child(shape)
	add_child(tap_body)


func _make_eye(eye_name: String, side: float) -> Node3D:
	var eye := BO.joint(_head, eye_name, Vector3(side * 0.11, 0.03, 0.265))
	BO.part(eye, "Sclera", BO.sphere(0.075, 14), Palette.EYE_WHITE, Vector3.ZERO, Vector3(1, 1.1, 0.5))
	BO.part(eye, "Iris", BO.sphere(0.048, 12), Palette.EYE_IRIS, Vector3(0, 0, 0.025), Vector3(1, 1.1, 0.5))
	BO.part(eye, "Pupil", BO.sphere(0.028, 10), Palette.EYE_DARK, Vector3(0, 0, 0.036), Vector3(1, 1.1, 0.5))
	BO.part(eye, "Highlight", BO.sphere(0.012, 8), Palette.EYE_WHITE, Vector3(0.012, 0.014, 0.045), Vector3(1, 1, 0.5))
	return eye
