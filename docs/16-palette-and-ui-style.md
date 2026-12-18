# 16 - Palette and UI Style
Code source: `scripts/core/palette.gd`. Change there AND here together.

## Mimi
| Name | Hex | Use |
|---|---|---|
| FUR | #9BB4F0 | main fur |
| FUR_LIGHT | #F4EBDD | belly, paws, tail tip |
| FUR_DARK | #5F77C9 | brows, shading accents |
| ACCENT_PINK | #FF9FB8 | inner ear, cheeks |
| ACCENT_PINK_DARK | #E8607F | nose |
| ACCENT_GOLD | #FFD66B | chest star |
| EYE_IRIS | #3BC0A8 | iris |
| EYE_DARK | #1F2340 | pupil |

## Room
Wall #FFE9CF, wall accent #FFC9A8, floor #D9A878, rug #7FD1C4, furniture #B97A57 /
#8A5638, window sky #BFE6FF, pet bed #FF9FB8, bowl #FFD66B, toy #FF7A59, plant #6CC77A.

## Light
Background #BFE6FF, ambient #FFF3E3 (energy 0.65), key light #FFF1D6 (energy 1.0).

## UI
Primary #6C63FF, text #1F2340, light text #FFFFFF.
Rules: touch target >= 48 dp (about 130 px on 1080 wide), font >= 34 px for buttons,
text/background contrast ratio >= 4.5:1, never color-only meaning (add icon or text).
Final UI is built as native Godot Control scenes (Phase 09), not from the poster image.
