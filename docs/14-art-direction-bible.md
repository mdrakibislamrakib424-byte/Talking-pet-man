# 14 - Art Direction Bible (v1.0)

## Style in one line
Soft, round, colorful 3D cartoon. Friendly, calm, never scary. Readable on a small phone.

## Five pillars
1. **Round shapes** - spheres/capsules, no sharp spikes. Round = safe and cute.
2. **Big readable face** - eyes are the main emotional tool. Face must read at thumbnail size.
3. **Limited palette** - max 8 colors per character, 6 per room object group (docs/16).
4. **Soft light** - one warm key light + warm ambient. No harsh black shadows.
5. **Mobile first** - every asset obeys the budgets in docs/18. Beauty comes from color and
   shape, not polygon count.

## Shape language
| Element | Shape | Why |
|---|---|---|
| Pet body/head | Sphere family | Friendly, huggable |
| Ears | Soft cones, tilted outward | Expressive, silhouette |
| Furniture | Rounded boxes, chunky | Toy-like, easy to read |
| UI buttons | Rounded rectangles / circles | Matches world |

## Silhouette test
Fill the character solid black. If you still recognise "Mimi" (round head, two ears,
curled tail), the design passes. Do this for every new pose/outfit.

## Camera
Fixed 3/4 view from front-right, slightly above (see docs/18). Pet always readable.

## DO
- Big eyes, small mouth, rosy cheeks, cloud-tipped tail (our signature).
- Warm cream walls, teal and pink accents.
- Squash and stretch on every reaction.

## DON'T
- Copy any existing character, logo, UI, sound or room layout (store rejection risk).
- Use realistic textures, dark horror tones, sharp teeth, scary eyes.
- Add more than one real-time light.
- Change the palette without updating `scripts/core/palette.gd` and docs/16.

## Reference policy
The concept poster ("Mimi World") is mood-board only. The final character is an ORIGINAL
design (docs/15). Never trace or edit another artist's work.
