## ADDED Requirements

### Requirement: Sourced combat artwork
The project SHALL use documented redistributable sprite artwork and keep simulation independent of presentation.

#### Scenario: Vertical counter
- **WHEN** a downward strike connects above the Watcher
- **THEN** the attack strip shows the cut below the player, a contact spark appears and the simulation still grants the recorded rebound

#### Scenario: Arena movement
- **WHEN** the player crosses the fighting area at dash speed
- **THEN** the camera stays fixed horizontally in the combat interval and both actors stay in view

### Requirement: Readable timeline
The editor SHALL distinguish recorded and unrecorded time and show one-second intervals at desktop width.

#### Scenario: Branch after wrapping
- **WHEN** the user clicks tick 268 after the full replay and increases outgoing damage by one
- **THEN** pressing Step without movement lands a two-point hit at tick 269
