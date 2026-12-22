## Why

The previous scene relied on three player poses, a single sentinel image and identical motion in combat and exploration. Players need to read the blade direction while moving between ledges.

## What Changes

- Use redistributable existing graphics, with original authors and terms recorded in [the art credits](../../../docs/Art.md).
- Use different animation cells for airborne, grounded and attack states. Hold framing through a dash on the ridge.
- Improve contextual prompts and timeline navigation in the editor.

## Capabilities

### New Capabilities

- `vault-presentation` covers the animation, camera and inspector.

## Impact

The template owns all art and source changes. No engine API, player input, collision volume, damage or simulation clock changes.
