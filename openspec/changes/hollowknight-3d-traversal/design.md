## Goals

Use Q8 positions in all three dimensions. Make the backtrack visible and let authors change the level without touching host input. Keep the demonstration independent of a display for offline testing.

## Decisions

- Map defines five static one-way platforms. Proof checks the five editor cube transforms against the collision tops. A mismatch blocks startup.
- World returns the next state from directional input and two edges. The patrol follows a tick-indexed triangle wave. Contact and falls return the courier to the crossing without clearing acquired progress.
- Route feeds ordinary controls. Tests fix the final state and the rolling hash of all 332 steps. The window independently checks synthetic presentation intervals through BlackEngine FixedTick.
- Stone projects X, Y and Z onto the fixed camera. Render restores a cached scene, interpolates snapshots and draws actors and the HUD. OpenGL presents the RGB frame.

## Boundaries

Platforms have pass-through undersides. The fixed camera and sprite characters do not provide a free-camera mesh renderer. A new run clears the session. There is no persistent save, level streaming or network transport.
