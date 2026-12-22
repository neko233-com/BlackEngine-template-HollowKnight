## Simulation

All actions consume 60 Hz Q8 state. A three-tick windup locks direction. Five active ticks share a single hit latch. Recovery lasts ten ticks, with a six-tick input window and a four-tick hit stop that preserves queued inputs. Walking off an edge grants four ticks to jump. Releasing jump only cuts a voluntary ascent. A successful downstrike restores aerial options.

The warden announces the dive before committing to a direction. A committed dive can withstand a strike. Defeating the warden requires five hits at default damage. Each successful strike grants one energy up to six. Remaining still for 40 ticks while holding focus trades two energy for one HP.

## Editor

The project session stores 360 independent snapshots. Seeking pauses simulation. Playing without changing input reads the recorded future. A different action or damage edit replaces the future from that point. Practice resets the encounter at the ridge after death. Journey starts at the crossing. Replay begins with reference damage.

The window uses BlackEngine's GameFrames.Fit and FixedTick. A separate editor check loads the scene using Source.SceneOk and verifies its Watch node. The native GUI draws the inspector and timeline around the same composed frame used by gameplay. Audio uses an asynchronous macOS queue and can be muted independently of simulation.

## Limits

This project editor covers one encounter. It neither starts the Windows-only desktop workspace nor edits system templates. Changes to damage last only during the session. Physical keyboard feel and audio quality require a human assessment.
