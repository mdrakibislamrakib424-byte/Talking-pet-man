# 19 - Asset Pipeline, Sourcing and Naming

## Folder rules
| Type | Folder |
|---|---|
| Pet model/rig/animations (.glb) | assets/models/pet/ |
| Props/furniture (.glb) | assets/models/props/ |
| Room shell (.glb) | assets/models/rooms/ |
| Textures | assets/textures/ |
| Audio | assets/audio/ |
| Fonts | assets/fonts/ |
| Concept art, sheets | docs/art/ |
Format: **.glb** only (binary glTF). Scale: 1 unit = 1 metre. Forward = +Z (Godot).

## Naming
`type_name_variant_v##.ext` lowercase, underscores. Examples: `pet_mimi_base_v01.glb`,
`prop_bed_round_v01.glb`, `tex_mimi_atlas_v01.png`, `sfx_pop_01.ogg`.

## Texture rules
Power-of-two sizes, pet atlas <= 1024, props <= 512, no alpha unless needed, keep source
files outside the game folder.

## How to get the FINAL pet model (choose ONE path)
| Path | What | Pros | Cons |
|---|---|---|---|
| A. Licensed/CC0 base | Find a low-poly animal base with permissive license (CC0 / commercial OK), recolor + retarget | Fastest, free/cheap | Must follow Mimi's design, must verify license |
| B. Commission | Pay a 3D artist, give docs/14-17 as the brief | Best quality, original | Costs money, needs review rounds |
| C. Blender in the cloud | Script/edit in Blender on a cloud PC or Codespace (CLI) | Full control | Steep learning curve; hard on phone |
| D. AI 3D generator | Generate base mesh, clean up | Quick start | Rigging/cleanup needed; check commercial terms |
**Recommended order for you (solo, phone-first): A for V1 prototype -> B when budget allows.**
Keep the proxy pet until the new model passes `bash tools/check-assets.sh`.

## License rule (every asset, no exception)
Before adding any file: add a row in docs/asset-register.csv with source URL, author,
license, whether attribution is required. If the license is unclear, do NOT use it.
Columns: asset_id,file_path,type,source_url,author,license,attribution_required,date_added,notes

## Adding a model (steps)
1. Put the .glb in the right folder (use the Codespace; large files are tracked by Git LFS).
2. Add the asset-register row.
3. Run `bash tools/check-assets.sh` -> must end "PASS".
4. Commit: `art: add pet base model v01`.
Note: Git LFS free quota is limited. Keep models small and avoid re-uploading.
