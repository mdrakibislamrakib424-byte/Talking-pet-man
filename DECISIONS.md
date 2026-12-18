# Decision Log

| Date | Decision | Reason |
|---|---|---|
| 2026-12-18 | Build Talking Pet Game before Global Kids Learning World | Smaller scope, learns full pipeline |
| 2026-12-18 | Godot 4, Android first, GitHub + Actions | Matches roadmap |
| 2026-12-18 | V1 = 1 pet, 1 room, voice repeat, 4 care actions, 1 mini-game | Quality and stability first |
| 2026-12-18 | No ads/purchases at launch | Measure first, privacy safe |
| 2026-12-18 | Voice = record + pitch effect only (no speech recognition) | Keeps V1 offline and simple |
| 2026-12-18 | Pin Godot 4.6.3 stable | Mature maintenance release; upgrade via tools/versions.env |
| 2026-12-18 | GL Compatibility renderer | Widest support on low/mid Android |
| 2026-12-18 | One set of scripts in tools/ for Codespaces and Actions | Same result everywhere |
| 2026-12-18 | Package id com.rakib.talkingpet (placeholder) | Change before first Play upload |
| 2026-12-18 | Character "Mimi": original periwinkle chibi cat-like pet with cloud tail + gold star | Original, avoids copying the poster |
| 2026-12-18 | Proxy pet from primitives until final model exists | Unblocks code work without 3D art |
| 2026-12-18 | 1 real-time light + ambient; pet <= 8k tris | Low/mid Android performance |
| 2026-12-18 | Assets only as .glb, 1 unit = 1 m, license logged per asset | Consistency and store safety |
