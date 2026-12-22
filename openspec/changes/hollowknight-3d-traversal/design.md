## Goals

Use Q8 positions in all three dimensions. Make the backtrack visible and let authors change the level without touching host input. Keep the demonstration independent of a display for offline testing.

## Decisions

- Map defines five static one-way platforms. Proof checks the five editor cube transforms against the collision tops. A mismatch blocks startup.
- World returns the next state from movement, attack, dash and focus input. [Combat](../lantern-combat-editor/design.md) defines the guardian phases and death rules.
- Route feeds ordinary controls. Tests fix the final state and the rolling hash of all 434 steps. The window independently checks synthetic presentation intervals through BlackEngine FixedTick.
- The [side-view change](../side-view-cavern/design.md) supersedes the initial oblique camera. OpenGL presents a composed RGBA8 frame.

## Boundaries

Platforms have pass-through undersides. The side camera and sprite characters do not provide a free-camera mesh renderer. A new run clears the session. There is no persistent save, level streaming or network transport.
