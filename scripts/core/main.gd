extends Node3D
## Phase 02 placeholder scene: proves touch input + 3D + Android build work.
## Replaced by the real boot/main scenes in Phase 04.

@onready var _camera: Camera3D = $Camera3D
@onready var _light: DirectionalLight3D = $DirectionalLight3D
@onready var _pet: Node3D = $Pet
@onready var _body: StaticBody3D = $Pet/Body
@onready var _label: Label = $UI/Label

var _tween: Tween
var _taps: int = 0


func _ready() -> void:
	_camera.look_at(Vector3(0, 0.8, 0))
	_light.rotation_degrees = Vector3(-50, -30, 0)


func _unhandled_input(event: InputEvent) -> void:
	# Touch is emulated as mouse input (project default), so one code path works on phone and PC.
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_try_tap(event.position)


func _try_tap(screen_pos: Vector2) -> void:
	var origin: Vector3 = _camera.project_ray_origin(screen_pos)
	var end: Vector3 = origin + _camera.project_ray_normal(screen_pos) * 100.0
	var query := PhysicsRayQueryParameters3D.create(origin, end)
	var hit: Dictionary = get_world_3d().direct_space_state.intersect_ray(query)
	if not hit.is_empty() and hit["collider"] == _body:
		_react()


func _react() -> void:
	_taps += 1
	_label.text = "Hello! (taps: %d)" % _taps
	if _tween:
		_tween.kill()
	_pet.scale = Vector3.ONE
	_tween = create_tween()
	_tween.tween_property(_pet, "scale", Vector3(1.2, 0.8, 1.2), 0.08)
	_tween.tween_property(_pet, "scale", Vector3(0.9, 1.2, 0.9), 0.12)
	_tween.tween_property(_pet, "scale", Vector3.ONE, 0.10)
