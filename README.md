# Talking Pet Game (working title: Mimi World)

Android-first 3D virtual pet. Player talks, the pet repeats the voice (pitch effect),
and the player cares for it, plays, dresses it up and sees its mood change.

- Engine: Godot 4 (version pinned in Phase 2)
- Workflow: Android phone -> GitHub -> Codespaces -> GitHub Actions -> APK/AAB
- Status: **Phase 01 - Product Definition (complete when exit checklist is signed)**

## Current phase
See `docs/10-phase-01-exit-checklist.md`. Next: Phase 02 - GitHub & Cloud Setup.

## Documents (read in this order)
| File | Purpose |
|---|---|
| docs/01-product-brief.md | One-page: what, who, why |
| docs/02-game-design-document.md | Full GDD: loop, systems, numbers |
| docs/03-feature-priority.md | Must / Should / Later list (V1 lock) |
| docs/04-screen-flow.md | All screens + navigation |
| docs/05-monetization-principles.md | Money and privacy rules |
| docs/06-competitor-research.md | Research template (to fill) |
| docs/07-scope-control.md | Rules to stop scope creep |
| docs/08-risk-register.md | Risks + mitigation |
| docs/asset-register.csv | License record for EVERY asset |
| DECISIONS.md | Decision log |

## Folder structure
```
project.godot / export_presets.cfg   (added in Phase 02/04)
scenes/    boot, main, rooms, character, minigames
scripts/   core, pet, voice, emotion, save, ui
assets/    models, textures, animations, audio, fonts
ui/        UI themes and shared UI scenes
tests/     automated tests
docs/      all documents
.github/workflows/   validate.yml, android-build.yml (Phase 02/14)
```

## Commit message rule
`type: short description` where type = feat, fix, docs, art, build, chore.
Example: `docs: lock V1 feature list`

## Secrets rule
Keystore, passwords and API keys are NEVER committed. Use GitHub Secrets only.
