extends SceneTree
## Phase 03 asset checker (the "Exit check": scale, materials, skeleton).
## Run: bash tools/check-assets.sh   (checks every .glb/.gltf under assets/models)

const MODEL_DIR := "res://assets/models"
const PET_DIR := "res://assets/models/pet"
const PET_MIN_HEIGHT := 0.7
const PET_MAX_HEIGHT := 1.4
const PET_MAX_TRIS := 10000
const PET_MAX_BONES := 30
const MAX_MATERIALS := 4
const WARN_BONES := ["Root", "Hips", "Spine", "Head", "Jaw", "EarL", "EarR", "Tail1"]

var _fails: int = 0


func _initialize() -> void:
	var files: Array[String] = []
	_collect(MODEL_DIR, files)
	if files.is_empty():
		print("INFO: no 3D models in assets/models yet (blockout phase). Nothing to check.")
		quit(0)
		return
	for f in files:
		_check(f)
	print("---")
	if _fails > 0:
		print("FAIL: %d problem(s) found" % _fails)
		quit(1)
	else:
		print("PASS: all models OK")
		quit(0)


func _collect(dir_path: String, out: Array[String]) -> void:
	var d := DirAccess.open(dir_path)
	if d == null:
		return
	d.list_dir_begin()
	var n: String = d.get_next()
	while n != "":
		if not n.begins_with("."):
			var p: String = dir_path.path_join(n)
			if d.current_is_dir():
				_collect(p, out)
			elif n.get_extension().to_lower() in ["glb", "gltf"]:
				out.append(p)
		n = d.get_next()
	d.list_dir_end()


func _fail(path: String, msg: String) -> void:
	_fails += 1
	print("FAIL: %s - %s" % [path, msg])


func _check(path: String) -> void:
	var res = load(path)
	if not (res is PackedScene):
		_fail(path, "cannot load as a scene (import problem)")
		return
	var inst: Node = (res as PackedScene).instantiate()
	root.add_child(inst)

	var tris: int = 0
	var mats: Dictionary = {}
	var box := AABB()
	var first: bool = true
	for m in inst.find_children("*", "MeshInstance3D", true, false):
		var mi := m as MeshInstance3D
		if mi.mesh == null:
			continue
		tris += int(mi.mesh.get_faces().size() / 3.0)
		for i in mi.mesh.get_surface_count():
			var mt: Material = mi.get_active_material(i)
			if mt != null:
				mats[mt.get_instance_id()] = true
		var b: AABB = mi.global_transform * mi.get_aabb()
		if first:
			box = b
			first = false
		else:
			box = box.merge(b)

	var skeletons: Array = inst.find_children("*", "Skeleton3D", true, false)
	var bones: int = 0
	if not skeletons.is_empty():
		bones = (skeletons[0] as Skeleton3D).get_bone_count()

	print("%s: tris=%d materials=%d height=%.2fm bones=%d" % [path, tris, mats.size(), box.size.y, bones])

	if mats.size() > MAX_MATERIALS:
		_fail(path, "too many materials (%d > %d). Merge into an atlas." % [mats.size(), MAX_MATERIALS])

	if path.begins_with(PET_DIR):
		if box.size.y < PET_MIN_HEIGHT or box.size.y > PET_MAX_HEIGHT:
			_fail(path, "pet height %.2fm outside %.1f-%.1f m (scale: 1 unit = 1 metre)" % [box.size.y, PET_MIN_HEIGHT, PET_MAX_HEIGHT])
		if tris > PET_MAX_TRIS:
			_fail(path, "too many triangles (%d > %d)" % [tris, PET_MAX_TRIS])
		if skeletons.is_empty():
			_fail(path, "no skeleton found (pet must be rigged)")
		elif bones > PET_MAX_BONES:
			_fail(path, "too many bones (%d > %d)" % [bones, PET_MAX_BONES])
		else:
			var sk := skeletons[0] as Skeleton3D
			for bn in WARN_BONES:
				if sk.find_bone(bn) == -1:
					print("WARN: %s - bone '%s' not found (map it in Phase 05)" % [path, bn])
	inst.queue_free()
