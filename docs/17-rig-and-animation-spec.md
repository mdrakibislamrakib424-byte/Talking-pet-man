# 17 - Rig and Animation Spec

## Skeleton (final model must follow or be mapped to this)
```
Root
└─ Hips
   ├─ Spine
   │  └─ Head
   │     ├─ Jaw
   │     ├─ EarL
   │     ├─ EarR
   │     ├─ EyeL
   │     └─ EyeR
   ├─ Tail1 -> Tail2
   ├─ FrontLegL, FrontLegR
   └─ BackLegL, BackLegR
```
15 bones. Limits (mobile): max 30 bones, max 4 bone influences per vertex.
Names are PascalCase, no spaces. If a licensed model uses other names, map them with a
Godot BoneMap in Phase 05. `tests/asset_check.gd` warns about missing names.
The blockout pet (`scripts/pet/pet_blockout.gd`) already uses the same joint names.

## Facial control (minimum for V1)
Blink (both eyes), mouth open (talk), smile/frown curve, brow tilt, plus ear tilt.
Implementation options: blendshapes (preferred) or small face bones.

## Animation list (V1 = 8)
| Name | Loop | Length | Notes |
|---|---|---|---|
| Idle | yes | 3.0 s | breathing, tail sway, ear twitch |
| Walk | yes | 1.0 s | short steps |
| Sit | no | 0.8 s | to sitting pose |
| Wave | no | 1.2 s | greeting |
| Happy | no | 1.0 s | hop + squash/stretch |
| Eat | yes | 1.2 s | chew |
| Sleep | yes | 4.0 s | slow breathing, eyes closed |
| Talk | yes | 0.4 s | mouth open/close layered |
Rules: 30 fps authoring, no root motion (code moves the pet), names exactly as above,
animations stored in one AnimationLibrary, exported as .glb.

## Emotions -> look (implemented in the blockout)
| Emotion | Eyes | Brows | Mouth | Tail | Body |
|---|---|---|---|---|---|
| Happy | open | neutral | smile | wag | gentle bob |
| Sad | half open | inner up | frown | slow | head down |
| Sleepy | nearly closed | relaxed | flat | slow | head droops |
| Hungry | open | worried | small open | medium | fidget |
| Excited | wide | raised | big smile+open | fast | big bob |
