## ADDED Requirements

### Requirement: Three-dimensional traversal
The simulation SHALL check both horizontal axes on every landing and grant one additional jump per landing or successful aerial downstrike after collecting the wing.

#### Scenario: Untrained jump
- **WHEN** the courier tries to double jump east from spawn
- **THEN** the second impulse is ignored and the higher watch platform cannot be reached

#### Scenario: Depth and recovery
- **WHEN** the courier moves beyond an island's depth and falls into the void
- **THEN** the courier respawns at the crossing with earned abilities and guardian progress intact

### Requirement: Return route
The game SHALL require the wing and the guardian's defeat before the beacon can light.

#### Scenario: Complete the vault
- **WHEN** the player jumps across both western gaps, takes the wing, returns via the crossing, jumps twice east, strikes the guardian and reaches the beacon
- **THEN** the beacon lights and completion remains stable until a restart

#### Scenario: Sealed beacon
- **WHEN** the courier stands at the beacon while the guardian lives
- **THEN** the beacon remains sealed

### Requirement: Reproducible presentation
The sample SHALL use one input tape across headless verification and native presentation.

#### Scenario: Vary presentation rate
- **WHEN** the fixed-step accumulator receives synthetic 30, 60, 120, 144 and 240 Hz intervals
- **THEN** each run reaches the same state trace in 434 simulation ticks

#### Scenario: Inspect key frames
- **WHEN** the offline proof draws the start, pickup, leap, attack and completion
- **THEN** all five PNGs contain color, differ from each other and match a second draw pixel for pixel
