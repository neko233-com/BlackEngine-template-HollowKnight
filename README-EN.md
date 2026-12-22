# Lantern Vault

[中文](README.md) · [Combat rules](src/World.wang) · [Recorded inputs](src/Route.wang) · [Artwork](docs/Art.md)

You start within striking distance of the Watcher. In the combat editor, press **P** to unpause and **J** to land the first hit. As the Watcher dives, press **K** to dash through the attack. Turn around and strike again.

![The first hit lands at tick 269 in the combat editor](docs/Combat.png)

## Open the editor

You'll need PowerShell 7.7 or later, a desktop with OpenGL, and a native release build of [Wang](https://github.com/neko233-com/wang). Put [BlackEngine](https://github.com/neko233-com/BlackEngine) beside this project. The launcher looks for the compiler in `../wang/target/release/`. To choose another build, set `WANG_EXE` to the executable's absolute path.

Run this from the project root the first time. `-Prepare` fetches and verifies the [pinned version of wang-gui](window/wang.lock).

```powershell
pwsh -NoProfile -File ./run.ps1 -Mode editor -Prepare
```

After that, use `pwsh -NoProfile -File ./run.ps1 -Mode editor`. To play without the editor, run `pwsh -NoProfile -File ./run.ps1`. Both sessions have a 10-minute limit by default. Add `-Seconds 1800` for half an hour.

## Fight on the ridge

The Watcher telegraphs its dive with a red eye. Wait for the lunge before you dash. The game runs at 60 ticks per second.

| Key | Action |
| --- | --- |
| A / D or ← / → | Move and turn. |
| Space | Tap for a short hop or hold for a full jump. With the wing, press again in midair to double-jump. |
| J | Strike in the direction you're facing. Each hit earns 1 energy. |
| W + J or ↑ + J | Strike upward. |
| S + J or ↓ + J | Strike downward in midair. A hit bounces you back up and restores your double jump and air dash. |
| K | Dash through an attack. The dash lasts 8 ticks and has a 30-tick cooldown. |
| Hold L | Stand still for 40 uninterrupted ticks to spend 2 energy and recover 1 HP. |
| M / Esc | Toggle sound on macOS / quit. |

![The courier rebounds after a downward strike](docs/Rebound.png)

Press **B** to restart the fight. In practice, you already have the wing. If you die, you start again on the ridge.

Press **R** to play from the start. Head left across two gaps to pick up the wing, then retrace your steps and double-jump onto the high ledge to the right. Defeat the Watcher and light the beacon. If you die on this route, you keep the wing once you've found it, and a defeated warden stays down.

## Change the outcome of one hit

1. Click **Replay**. After the first hit at tick 269, press **P** to pause.
2. Click the timeline to go back to tick **268**. Use **-1 tick** to step back or **N** to step forward. Press **T** to see the hitboxes.
3. Click **+** next to **Your strike** to raise the damage from 1 to 2. Press **N** once. The Watcher should now have **3 HP** left instead of 4.

The timeline holds the last 360 ticks (six seconds). Press **P** after rewinding to watch the same events again. To take over, try a different move or change the damage. The recording branches there. Damage settings range from 1 to 5 and last only for this session. **Replay** restores the defaults.

## Check a build

The [combat editor](Editor/Session.wang) shares the game's simulation and uses BlackEngine's GameFrames to size the viewport. You can inspect the 3D cavern from the side without installing the full Windows editor.

For a headless test, run the following command. It validates the scene, runs the Wang tests in the VM and natively, then checks the replay and saved frames in an AOT build.

```powershell
pwsh -NoProfile -File ./run.ps1 -Mode verify
```

The windowed check loads the scene through [BlackEngine's scene reader](Editor/SceneCheck.wang), opens a muted editor, tests stepping and branching, and saves the editor view and key frames in `build/shots/`.

```powershell
pwsh -NoProfile -File ./run.ps1 -Mode editor-check
```

In the recorded macOS run on an Apple M4, the courier lit the beacon at tick **434** with **5 HP** and no deaths. The replay trace was `2123614261` and the final state hash was `883096865`. The editor requested a 1920 × 1080 window and received a 1920 × 953 client area.

The scene reader ran successfully in the AOT build. Strict ownership checks still reported issues in the upstream `Source.wang`. The run didn't cover the full Windows editor, other platforms, how the controls feel on a physical keyboard, or sound quality.
