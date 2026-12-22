## Why

The earlier oblique view required a depth key to reach the wing and made the height of the ridge hard to judge. A side view should present the path with horizontal edges and preserve the 3D simulation.

## What Changes

- Bind the courier to a path through XZ, keep the vertical physics and show only XY through a tracking orthographic camera.
- Present original artwork in a 1280×720 frame with parallax, soft lighting and a foreground silhouette.
- Recheck the complete route, software composition and OpenGL readback.

## Capabilities

### New Capabilities

- `side-view` specifies side-on input, depth constraints and the layered camera.

## Impact

This template owns all changes. The local game.Step signature drops the depth input. Both consumers use the same recording. BlackEngine and wang-gui retain their interfaces.
