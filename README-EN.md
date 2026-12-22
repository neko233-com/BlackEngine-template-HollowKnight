# Lantern Vault

[中文](README.md) · [Combat](src/World.wang) · [Input recording](src/Route.wang) · [Artwork](docs/Art.md)

![First impact in the project combat editor](docs/Combat.png)

Practice a side-view duel in a three-dimensional cavern. Strike the warden, dash through its dive, turn to counter and rebound from an aerial downstrike.

## Start the combat editor

Use PowerShell 7.7+, an OpenGL desktop and a native [Wang](https://github.com/neko233-com/wang) release compiler. Place [BlackEngine](https://github.com/neko233-com/BlackEngine) alongside this checkout. Use the sibling `wang/target/release` directory or set `WANG_EXE` to the executable's absolute path. Omit `-Prepare` once the locked wang-gui dependency is ready.

```powershell
pwsh -NoProfile -File ./run.ps1 -Mode editor -Prepare
pwsh -NoProfile -File ./run.ps1 -Mode editor-check
```

Press **P** to play. Move with **A/D**, tap or hold **Space** to jump, **J** to strike, **W+J** to cut upward and **S+J** in the air to rebound on contact. **K** dashes. Hold **L** while standing still to spend two energy on healing. **M** toggles audio. **B** starts practice, **R** starts the journey and **Esc** exits.

**Replay** shows the route. Press **T** for hit volumes and **N** for one tick. Click the timeline to revisit the last six seconds. At tick 268 increase **Your strike** by one and step. The warden should have three HP left. Changed input or damage branches the recording.

The project editor uses BlackEngine's GameFrames and fixed-step clock. On Apple M4, the editor check loaded the project with the engine's scene reader and finished the encounter at tick 434 with five HP, trace `2123614261` and state `883096865`. The desktop provided a 1920×953 client area. The separate scene reader succeeds in AOT but its upstream Source.wang has outstanding ownership diagnostics. The full Windows workspace, other systems and subjective input and audio quality remain unverified.
