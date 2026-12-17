# 04 - Screen Flow

```mermaid
flowchart TD
  A[Boot / Splash] --> B{First launch?}
  B -- Yes --> C[Welcome + Tutorial]
  B -- No --> D[Home Room]
  C --> M[Microphone explanation]
  M --> D
  D --> E[Care menu: Feed / Bath / Sleep / Play]
  D --> F[Talk: Record + Replay]
  D --> G[Mini-game]
  D --> H[Wardrobe]
  D --> I[Settings]
  G --> R[Result + Coins] --> D
  I --> P[Privacy + Delete recordings]
  I --> X[Reset progress - confirm]
  F -. permission denied .-> N[Fallback message]
```

## Screens (V1)
| # | Screen | Main elements | Notes |
|---|---|---|---|
| 1 | Boot | Logo, loading | Cold-start safe |
| 2 | Welcome/Tutorial | 3-4 short steps | Teach voice-repeat + care |
| 3 | Mic explanation | Why, what is stored, Allow/Not now | Before OS permission |
| 4 | Home Room | Pet, needs bars, coins, action buttons | Main screen |
| 5 | Talk | Record button, level meter, replay | Max 5 s |
| 6 | Mini-game | Game area, score, pause | |
| 7 | Result | Coins earned, Continue | |
| 8 | Wardrobe | Item grid, equip | |
| 9 | Settings | Volume, privacy, delete, reset | |

## UI rules
Big touch targets (>= 48 dp), clear icons, little text, works on common Android ratios.
