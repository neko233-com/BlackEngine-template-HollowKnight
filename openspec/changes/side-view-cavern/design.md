## Simulation

The walking line has Q8 depth X/5 truncated toward zero. Each step adds the difference of quantized endpoint depths to the previous Z. A lateral round trip cancels exactly. A displaced actor retains its offset, so tests can catch missing Z checks. The sentinel patrols independently in Z.

## Camera and lighting

Map positions become screen pixels at 86 pixels per world unit. Both axes use the same scale. Camera lift follows the approach to the watch platform, preserving jump height on screen. The sky scrolls at one quarter horizontal speed. The foreground moves at eight fifths. The lamp illuminates the projected rock face according to the XYZ separation from that face.

## Ownership and cost

The view owns the premultiplied RGBA8 surface, color-graded distance layer, immutable rock spans and filtered sprite cells. OpenGL receives a single composed frame. Software composition and native submission are measured separately. See [the measurements](../../../README.md).

## Scope

The camera holds its side orientation. There is no free camera, free depth movement or general-purpose 3D lighting pipeline. The original wing, gate and one-way surfaces remain.
