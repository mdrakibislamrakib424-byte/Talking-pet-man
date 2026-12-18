extends Node3D
## Phase 03 main room blockout + lighting rig (docs/18-room-and-lighting-spec.md).
## Room is a cut-away: back wall (-Z) and left wall (-X); camera looks from +X/+Z.

const BO = preload("res://scripts/core/blockout.gd")
const Palette = preload("res://scripts/core/palette.gd")

const W := 3.6
const D := 3.6
const H := 2.6


func _ready() -> void:
	_build()
	_build_lighting()


func _build() -> void:
	BO.part(self, "Floor", BO.box(Vector3(W, 0.1, D)), Palette.FLOOR, Vector3(0, -0.05, 0))
	BO.part(self, "WallBack", BO.box(Vector3(W + 0.1, H, 0.1)), Palette.WALL, Vector3(-0.05, H / 2.0, -D / 2.0 - 0.05))
	BO.part(self, "WallLeft", BO.box(Vector3(0.1, H, D)), Palette.WALL_ACCENT, Vector3(-W / 2.0 - 0.05, H / 2.0, 0))
	BO.part(self, "SkirtBack", BO.box(Vector3(W, 0.12, 0.03)), Palette.FURNITURE_DARK, Vector3(0, 0.06, -D / 2.0 + 0.015))
	BO.part(self, "SkirtLeft", BO.box(Vector3(0.03, 0.12, D)), Palette.FURNITURE_DARK, Vector3(-W / 2.0 + 0.015, 0.06, 0))

	# Window (back wall)
	BO.part(self, "WindowFrame", BO.box(Vector3(1.2, 1.2, 0.04)), Palette.FURNITURE_DARK, Vector3(0.6, 1.5, -D / 2.0 + 0.02))
	BO.part(self, "WindowGlass", BO.box(Vector3(1.0, 1.0, 0.02)), Palette.WINDOW_SKY, Vector3(0.6, 1.5, -D / 2.0 + 0.045), Vector3.ONE, true)

	# Floor items
	BO.part(self, "Rug", BO.cyl(0.95, 0.02), Palette.RUG, Vector3(0, 0.01, 0.3))
	BO.part(self, "PetBed", BO.cyl(0.5, 0.16), Palette.BED, Vector3(-1.2, 0.08, -1.15))
	BO.part(self, "PetBedCushion", BO.cyl(0.38, 0.06), Palette.BED_CUSHION, Vector3(-1.2, 0.17, -1.15))
	BO.part(self, "FoodBowl", BO.cyl(0.14, 0.07), Palette.BOWL, Vector3(1.0, 0.035, 0.7))
	BO.part(self, "ToyBall", BO.sphere(0.1), Palette.TOY, Vector3(-0.9, 0.1, 0.9))

	# Cabinet + plant (back right)
	BO.part(self, "Cabinet", BO.box(Vector3(0.8, 0.55, 0.5)), Palette.FURNITURE, Vector3(1.2, 0.275, -1.5))
	BO.part(self, "PlantPot", BO.cyl(0.09, 0.14, 16), Palette.TOY, Vector3(1.2, 0.62, -1.5))
	BO.part(self, "PlantLeaves", BO.sphere(0.15), Palette.PLANT, Vector3(1.2, 0.8, -1.5))

	# Left wall: shelf + picture
	BO.part(self, "Shelf", BO.box(Vector3(0.25, 0.05, 1.2)), Palette.FURNITURE_DARK, Vector3(-W / 2.0 + 0.125, 1.4, 0.2))
	BO.part(self, "ShelfBox1", BO.box(Vector3(0.18, 0.16, 0.2)), Palette.ACCENT_PINK, Vector3(-W / 2.0 + 0.13, 1.5, 0.0))
	BO.part(self, "ShelfBox2", BO.box(Vector3(0.18, 0.22, 0.2)), Palette.RUG, Vector3(-W / 2.0 + 0.13, 1.53, 0.4))
	BO.part(self, "PictureFrame", BO.box(Vector3(0.03, 0.5, 0.4)), Palette.FURNITURE_DARK, Vector3(-W / 2.0 + 0.015, 1.9, -0.9))
	BO.part(self, "PictureArt", BO.box(Vector3(0.03, 0.4, 0.3)), Palette.ACCENT_GOLD, Vector3(-W / 2.0 + 0.025, 1.9, -0.9))


func _build_lighting() -> void:
	# Budget: ONE real-time light (key) + ambient. No extra lights on low-end phones.
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Palette.BACKGROUND
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Palette.AMBIENT
	env.ambient_light_energy = 0.65
	var we := WorldEnvironment.new()
	we.name = "WorldEnvironment"
	we.environment = env
	add_child(we)

	var sun := DirectionalLight3D.new()
	sun.name = "KeyLight"
	sun.light_color = Palette.KEY_LIGHT
	sun.light_energy = 1.0
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 10.0
	sun.rotation_degrees = Vector3(-50, 25, 0)
	add_child(sun)
