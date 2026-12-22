# Lantern Vault

[中文](README.md) · [World](src/World.wang) · [Route](src/Route.wang) · [Art sources](docs/Art.md)

![Lantern Vault opening frame](docs/Vault.png)

Explore a 3D cave through a 2D side camera. Walk left and jump across two gaps to collect the wing. Return to the crossing and double jump onto the eastern ridge. Slash the sentinel and jump to the beacon.

## Run

Use PowerShell 7.7+ and the host [Wang](https://github.com/neko233-com/wang) release compiler. Place [BlackEngine](https://github.com/neko233-com/BlackEngine) alongside this repository. Put the compiler in the sibling `wang/target/release` directory or set `WANG_EXE` to its absolute path.

```powershell
pwsh -NoProfile -File ./run.ps1 -Mode verify
pwsh -NoProfile -File ./run.ps1 -Prepare
pwsh -NoProfile -File ./run.ps1 -Mode replay
pwsh -NoProfile -File ./run.ps1 -Mode smoke
```

Verification is headless. The first window run uses `-Prepare` to resolve and verify wang-gui v0.4.0. Subsequent runs can omit it. The native window requires OpenGL.

Move with **A/D** or the left and right arrow keys. Press **Space** to jump and press again near the apex once you have the wing. Use **J** to strike. Falling preserves progress until **R** restarts the session. **Esc** exits.

The simulation uses 60 Hz Q8 steps. The path carries the player through X and Z with a single left or right input. Depth still matters for landings, combat and the lantern. The orthographic camera tracks the route without tilting the horizon. A 1280×720 software compositor combines the painted sky, procedural rocks, sprite atlas, moving lights and foreground silhouettes. OpenGL presents the result. Keep [editor geometry](assets/main.scene) and [collision geometry](src/Map.wang) aligned.

On macOS with Apple M4 all nine cases passed on VM and native. AOT verified five PNG readbacks. The native replay ended at tick 332 with zero deaths and state hash `1649373006`. The smoke run checked two GPU scanlines and trace `478797278` across five simulated presentation rates. Windows, Linux and manual keyboard completion remain unverified.
