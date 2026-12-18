extends Node3D
## Phase 03 test scene: blockout room + proxy pet + emotion buttons.
## Replaced by the real boot/main scenes in Phase 04.

const Palette = preload("res://scripts/core/palette.gd")

const CAMERA_POS := Vector3(2.4, 2.9, 4.6)
const CAMERA_TARGET := Vector3(0.0, 0.85, 0.0)
const CAMERA_FOV := 52.0
const PET_YAW_DEG := 25.0

@onready var _camera: Camera3D = $Camera3D
@onready var _pet = $Pet
@onready var _label: Label = $UI/Label
@onready var _ui: CanvasLayer = $UI

var _taps: int = 0


func _ready() -> void:
	_camera.keep_aspect = Camera3D.KEEP_WIDTH
	_camera.fov = CAMERA_FOV
	_camera.position = CAMERA_POS
	_camera.look_at(CAMERA_TARGET)
	_pet.rotation_degrees.y = PET_YAW_DEG
	_label.add_theme_color_override("font_color", Palette.UI_TEXT)
	_build_buttons()
	_update_label()


func _build_buttons() -> void:
	var row := HBoxContainer.new()
	row.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	row.offset_left = 20.0
	row.offset_right = -20.0
	row.offset_top = -190.0
	row.offset_bottom = -50.0
	row.add_theme_constant_override("separation", 10)
	_ui.add_child(row)
	for emo in _pet.emotion_names():
		var b := Button.new()
		b.text = str(emo).capitalize()
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.add_theme_font_size_override("font_size", 34)
		b.pressed.connect(_on_emotion_pressed.bind(str(emo)))
		row.add_child(b)


func _on_emotion_pressed(emo: String) -> void:
	_pet.set_emotion(emo)
	_update_label()


func _update_label() -> void:
	_label.text = "Mood: %s   |   Taps: %d" % [str(_pet.emotion).capitalize(), _taps]


func _unhandled_input(event: InputEvent) -> void:
	# Touch is emulated as mouse input (project default): one code path for phone and PC.
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_try_tap(event.position)


func _try_tap(screen_pos: Vector2) -> void:
	var origin: Vector3 = _camera.project_ray_origin(screen_pos)
	var end: Vector3 = origin + _camera.project_ray_normal(screen_pos) * 100.0
	var query := PhysicsRayQueryParameters3D.create(origin, end)
	var hit: Dictionary = get_world_3d().direct_space_state.intersect_ray(query)
	if not hit.is_empty() and hit["collider"] == _pet.tap_body:
		_taps += 1
		_pet.react_tap()
		_update_label()
