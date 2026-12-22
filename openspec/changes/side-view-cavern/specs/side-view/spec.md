## ADDED Requirements

### Requirement: Side-on motion in a three-dimensional world
The game SHALL travel in X and Z on one left or right input while preserving independent depth checks on landings and strikes.

#### Scenario: Reach and return
- **WHEN** the courier traverses both western gaps and returns to the crossing
- **THEN** the wing is retained and both horizontal coordinates return to zero without pressing a depth key

#### Scenario: Depth miss
- **WHEN** the actor matches the horizontal and vertical range but lies outside the depth interval
- **THEN** the matching platform or target rejects the interaction

### Requirement: Orthographic presentation
The camera SHALL project X and Y with no skew or apparent platform top and use distinct scroll rates for the background, play area and foreground.

#### Scenario: Replaying the eastern leap
- **WHEN** the recording crosses the gap
- **THEN** the camera follows the approach to the ridge, the player stays visible and every point on a given landing plane shares the same screen height

#### Scenario: Check composition
- **WHEN** a camera crop intersects transparent, opaque and partially covered rock spans
- **THEN** the sky remains visible through gaps, opaque pixels replace it and translucent pixels blend without a seam
