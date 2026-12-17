# 02 - Game Design Document (GDD) v1.0

## 1. Core loop
Enter -> Interact (tap/drag/talk/feed/play) -> React (animation+face+sound) ->
Care (keep needs up) -> Reward (coins/XP/cosmetics) -> Return (daily goals).

## 2. Pet needs (V1: 4 meters, value 0-100)
| Need | Falls by | Restored by | Low effect |
|---|---|---|---|
| Hunger (fullness) | -1 per 6 min | Feed | Sad/hungry mood |
| Energy | -1 per 8 min awake | Sleep | Sleepy, slow walk |
| Hygiene | -1 per 10 min | Bath, brush | Grumpy mood |
| Fun | -1 per 5 min | Play, mini-game, talk | Sad mood |

Rules (important - keeps it kind and avoids manipulation):
- Values are clamped to 0..100. No negative or impossible state.
- The pet never dies and never runs away. Low needs only change mood.
- Offline time: when the app reopens, decay is capped (max 8 hours of decay) so the
  player is never punished for being away.
- No notifications in V1.
(Numbers are starting values; tune during Phase 07 playtests.)

## 3. Emotion system (V1: 5 emotions)
Happy, Sad, Sleepy, Hungry, Excited. Mood = highest-priority rule:
1. Energy < 20 -> Sleepy
2. Hunger < 25 -> Hungry
3. Fun < 25 or Hygiene < 20 -> Sad
4. All needs >= 70 or just rewarded -> Excited
5. Otherwise -> Happy
Each emotion maps to: animation, face, sound, UI icon.

## 4. Voice system (V1)
- Tap-to-record (hold or tap), max 5 seconds.
- Playback with pitch/speed effect (pet voice). This is NOT speech recognition.
- Microphone permission with a clear explanation screen first.
- Recording kept in temporary memory, deleted after playback unless the player
  chooses otherwise. Never uploaded.
- Handle: permission denied, no microphone, silence, too long.

## 5. Animations (V1: 8)
Idle, blink, walk, sit, wave, jump/happy, sleep, eat. Plus 5 face expressions and a
simple mouth-open/close while the pet "talks".

## 6. Care actions (V1)
Feed, Bath, Sleep, Play. (Water/brush teeth/clean room = later.)

## 7. Mini-game (V1: 1)
Simple tap/timing game, 30-60 seconds, rewards coins. No time-pressure punishment, no
ads required to continue.

## 8. Economy and customization
- Coins from mini-game and daily goals. Starter cosmetics: 3 hats/accessories.
- Equip/unequip. Rewards must never duplicate or corrupt the save.

## 9. Daily goals (V1: 3 goals per day)
Example: "Feed once", "Record a voice message", "Play a mini-game". Reward: coins.

## 10. Save data
Local JSON with a `version` field, backup-safe write (write temp file, then replace),
fallback if corrupted. Stores: needs, last-seen timestamp, coins, owned/equipped items,
settings, daily goals.

## 11. Settings
Sound/music volume, microphone info + delete recordings, language (V1: English;
Bangla later), reset progress, privacy text.

## 12. Technical budget (low-end Android)
- 30 FPS minimum, one room, <= 1 real-time light, compressed textures.
- Track APK size and memory at every milestone.

## 13. Placeholder-first rule
Start with a licensed/placeholder 3D pet. Replace with the final original character only
after the animation and voice pipeline works.
