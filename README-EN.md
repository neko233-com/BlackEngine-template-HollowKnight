# Lantern Vault

[中文](README.md) · [World](src/World.wang) · [Route](src/Route.wang)

An original 3D Metroidvania traversal sample in Wang. Explore the back of the vault, collect the wing, return to the crossing and use your new jump to reach the eastern ridge.

![Lantern Vault at the crossing](docs/Vault.png)

## Run

Use PowerShell 7.7+ and the host [Wang](https://github.com/neko233-com/wang) release compiler. Check out [BlackEngine](https://github.com/neko233-com/BlackEngine) alongside this repository. Place the compiler in the sibling `wang/target/release` directory or set `WANG_EXE` to its absolute path.

```powershell
pwsh -NoProfile -File ./run.ps1 -Mode verify
pwsh -NoProfile -File ./run.ps1 -Prepare
pwsh -NoProfile -File ./run.ps1 -Mode replay
pwsh -NoProfile -File ./run.ps1 -Mode smoke
```

Verification is headless. The first window run uses `-Prepare` to resolve and verify the locked wang-gui v0.4.0 dependency. Subsequent runs can omit it. The native window requires OpenGL.

Move with **WASD** or the arrow keys. Press **Space** to jump north and then west. Land near the wing. Return to the crossing, jump east and press **Space** again near the apex. Hit **J** near the red sentinel and jump to the beacon. Falling preserves progress until **R** restarts the session. **Esc** exits.

The simulation uses 60 Hz Q8 steps, independent X/Z movement and one-way landing planes at different Y heights. The camera is fixed. The native window presents a 640×360 software frame and interpolates positions between simulation ticks. Keep [editor geometry](assets/main.scene) and [collision geometry](src/Map.wang) aligned.

On macOS with Apple M4 the seven tests passed on both VM and native. The AOT route verified five PNG readbacks. The native replay ended at tick 332 with zero deaths and state hash `832528891`. The smoke run checked two GPU scanlines and the trace `2008721995` across five simulated presentation rates. Windows, Linux and manual keyboard completion remain unverified.
