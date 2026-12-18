# Talking Pet Game (working title: Mimi World)

Android-first 3D virtual pet. Player talks, the pet repeats the voice (pitch effect),
and the player cares for it, plays, dresses it up and sees its mood change.

- Engine: Godot 4.6.3 (pinned in `tools/versions.env`)
- Renderer: GL Compatibility (best reach on low/mid Android phones)
- Workflow: Android phone -> GitHub -> Codespaces -> GitHub Actions -> APK/AAB
- Status: **Phase 01-02 done. Phase 03 - Art Direction & Asset Pipeline in progress**

## Quick start (Codespace)
```
bash tools/setup-dev.sh       # once per new Codespace
bash tools/validate-godot.sh  # import + syntax check
bash tools/check-assets.sh    # checks 3D models (scale, tris, materials, skeleton)
bash tools/build-debug.sh     # optional: local APK (Actions builds it on push to main)
```

## Documents
| File | Purpose |
|---|---|
| docs/01-product-brief.md | One-page: what, who, why |
| docs/02-game-design-document.md | Full GDD |
| docs/03-feature-priority.md | Must / Should / Later (V1 lock) |
| docs/04-screen-flow.md | Screens + navigation |
| docs/05-monetization-principles.md | Money and privacy rules |
| docs/06-competitor-research.md | Research template |
| docs/07-scope-control.md | Scope rules |
| docs/08-risk-register.md | Risks |
| docs/10, 13, 20 | Exit checklists (Phase 01, 02, 03) |
| docs/11-phase-02-setup-guide.md | Phase 02 steps |
| docs/12-secrets-policy.md | Secrets rules |
| docs/14-art-direction-bible.md | Art style rules |
| docs/15-character-brief.md | Mimi character design |
| docs/16-palette-and-ui-style.md | Colors + UI rules |
| docs/17-rig-and-animation-spec.md | Skeleton + animations |
| docs/18-room-and-lighting-spec.md | Room, camera, lighting, budgets |
| docs/19-asset-pipeline-and-naming.md | Asset rules + sourcing |
| docs/asset-register.csv | License record for EVERY asset |
| DECISIONS.md | Decision log |

## Folder structure
```
project.godot, export_presets.cfg, icon.svg
scenes/ (boot, main, rooms, character, minigames)
scripts/ (core, pet, voice, emotion, save, ui)
assets/ (models/{pet,props,rooms}, textures, animations, audio, fonts)
tests/  (asset_check.gd)   ui/   docs/ (docs/art = concept images)
tools/               setup + build + check scripts (Codespaces AND Actions)
.devcontainer/       Codespace environment
.github/workflows/   validate.yml, android-build.yml
```

## Commit message rule
`type: short description` - types: feat, fix, docs, art, build, chore.

## Secrets rule
Keystore, passwords and API keys are NEVER committed. See docs/12-secrets-policy.md.
