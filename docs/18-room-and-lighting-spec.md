# 18 - Room and Lighting Spec (Main Room, V1)

## Size (metres)
Floor 3.6 x 3.6, height 2.6. Cut-away: back wall (-Z) and left wall (-X) only.
Origin (0,0,0) = floor centre. Pet stands on the rug at the origin.

## Objects (blockout, replace later)
Rug, pet bed, food bowl, toy ball, cabinet + plant, wall shelf, picture, window.
Each is a named node so it can be swapped for a real model without changing code.

## Camera (see `scripts/core/main.gd`)
Position (2.4, 2.9, 4.6), look at (0, 0.85, 0), FOV 52, keep-width (portrait friendly).
Tune only these constants if the framing needs change.

## Lighting budget
- Exactly 1 real-time DirectionalLight3D (warm), shadows on, shadow distance 10 m.
- Ambient color light 0.65. No other real-time lights.
- Window glass is UNSHADED (fake glow, free).
- If a low-end phone drops below 30 FPS: turn shadows off first, then lower texture size.

## Performance budget
| Item | Limit |
|---|---|
| Pet | <= 8,000 triangles, <= 3 materials, 1 texture atlas <= 1024 px |
| Room (all objects) | <= 15,000 triangles, <= 6 materials |
| Draw calls | <= 100 |
| Real-time lights | 1 |
| Renderer | GL Compatibility |
Check with Godot Debugger/Monitors on the real phone (Phase 12).

## Room expansion (later)
Bedroom, kitchen, bathroom, playroom, garden are post-V1 unless the V1 scope changes
(DECISIONS.md).
