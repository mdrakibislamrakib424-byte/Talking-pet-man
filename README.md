# Talking Pet Game (working title: Mimi World)

Android-first 3D virtual pet. Player talks, the pet repeats the voice (pitch effect),
and the player cares for it, plays, dresses it up and sees its mood change.

- Engine: Godot 4.6.3 (pinned in `tools/versions.env`)
- Renderer: GL Compatibility (best reach on low/mid Android phones)
- Workflow: Android phone -> GitHub -> Codespaces -> GitHub Actions -> APK/AAB
- Status: **Phase 01 done. Phase 02 - GitHub & Cloud Setup in progress**

## Quick start (Codespace)
```
bash tools/setup-dev.sh       # once per new Codespace
bash tools/validate-godot.sh  # import + syntax check
bash tools/build-debug.sh     # creates build/talking-pet-debug.apk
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
| docs/10-phase-01-exit-checklist.md | Phase 01 exit |
| docs/11-phase-02-setup-guide.md | Phase 02 steps |
| docs/12-secrets-policy.md | Secrets rules |
| docs/13-phase-02-exit-checklist.md | Phase 02 exit |
| docs/asset-register.csv | License record for EVERY asset |
| DECISIONS.md | Decision log |

## Folder structure
```
project.godot, export_presets.cfg, icon.svg
scenes/ (boot, main, rooms, character, minigames)
scripts/ (core, pet, voice, emotion, save, ui)
assets/ (models, textures, animations, audio, fonts)
ui/  tests/  docs/
tools/               setup + build scripts (used by Codespaces AND Actions)
.devcontainer/       Codespace environment
.github/workflows/   validate.yml, android-build.yml
```

## Commit message rule
`type: short description` - types: feat, fix, docs, art, build, chore.

## Secrets rule
Keystore, passwords and API keys are NEVER committed. See docs/12-secrets-policy.md.
