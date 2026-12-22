# Character animation

LuizMelo drew both characters and released both packs under [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). The 12 PNG strips in [assets/actors](../assets/actors/) match the files at the pinned revisions below. [Fighters.wang](../src/Fighters.wang) reads the strips from left to right, starting at frame 0. It mirrors and scales the sprites, then lights their exposed edges using neighboring alpha samples.

| Character | Artist’s page and license | Source files | Local copy |
| --- | --- | --- | --- |
| Player | [Fantasy Warrior](https://luizmelo.itch.io/fantasy-warrior) | [humbertodias/lutro-brawler at 6f76fd9](https://github.com/humbertodias/lutro-brawler/tree/6f76fd908482106abc02241293b631e855b39dbf/assets/images/warrior/Sprites) | [FantasyWarrior](../assets/actors/FantasyWarrior/) |
| Watcher | [Flying Eye from Monsters Creatures Fantasy](https://luizmelo.itch.io/monsters-creatures-fantasy) | [ItProgrammist/TheWayOfSeeker at fdc878c](https://github.com/ItProgrammist/TheWayOfSeeker/tree/fdc878c5ffbb4ffec278dcec66de910642056595/Monsters_Creatures_Fantasy/Flying%20eye) | [FlyingEye](../assets/actors/FlyingEye/) |

## Player

Each 162 × 162 cell uses the same foot anchor at (81, 101). At 3× scale, the standing figure is 129–135 pixels tall as the idle animation plays. Keep the transparent margins when replacing a strip.

| Strip | Frames used |
| --- | --- |
| `Idle.png` | 0–9, seven ticks per frame |
| `Run.png` | 0–7, four ticks per frame. Dash uses poses 1, 2, 5 and 6 with one faint trailing copy after the first tick. |
| `Jump.png`, `Fall.png` | 0–2 in each strip, selected by vertical velocity |
| `Take hit.png` | 0–2 during recoil |
| `Attack1.png` | Forward swing. Windup 1–3, cut 4, recovery 5–6. Frame 4 also supplies both vertical cuts. |
| `Attack2.png` | Upward strike. Windup 0–1, recovery 5. |
| `Attack3.png` | Downward strike. Windup 0 and 3, recovery 7. |

The original sword arc rotates with the player. At load time the renderer turns the full cutting pose a quarter turn in each direction. At draw time it uses the chest at (81, 76) as the pivot and mirrors the pose toward the recorded hit. On a downstrike the player can lean up to 27 pixels sideways and reach up to 9 pixels lower. The simulation in [World.wang](../src/World.wang) determines contact independently. During hit stop the blade counters and hit coordinates stay fixed.

## Watcher

Each 150 × 150 cell draws at 4× scale. The pupil sits about 24 pixels ahead of the anchor and 64 pixels above it during flight, windup and dive. Stagger and death use their own pivots.

| Strip | Frames used |
| --- | --- |
| `Flight.png` | 0–7 for patrol and recovery |
| `Attack.png` | 0–5 while winding up, then 6–7 during the dive |
| `Take Hit.png` | 0–3 on stagger, including one tick of the original white silhouette |
| `Death.png` | 0–3, each held for three ticks of the final hit effect. The sprite disappears when the effect ends. |
