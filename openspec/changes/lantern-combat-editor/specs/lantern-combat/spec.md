## ADDED Requirements

### Requirement: Responsive directional combat
The encounter SHALL use timed directional strikes, limited aerial mobility and a readable enemy attack.

#### Scenario: Counter from above
- **WHEN** an airborne downward cut connects in the X, Y and Z hit volume
- **THEN** one hit deals damage and grants one energy, the actors freeze briefly, and the courier rebounds with aerial movement restored

#### Scenario: Miss and dodge
- **WHEN** the player attacks away from the warden or dashes through its dive
- **THEN** the backward strike misses and the dash protects the courier only during its active frames

#### Scenario: Jump control
- **WHEN** a player releases jump early or walks across an edge
- **THEN** the voluntary ascent is cut short and the walking departure allows four ticks of jump grace

#### Scenario: Focus
- **WHEN** an injured player stands still and holds focus for forty uninterrupted ticks with sufficient energy
- **THEN** two energy restore one HP

### Requirement: Inspect and change a combat decision
The project editor SHALL support live practice and recorded play with a bounded rewind history.

#### Scenario: Replay and branch
- **WHEN** the user pauses at the first hit, rewinds one tick and changes outgoing damage
- **THEN** the next step reflects the new damage while the preceding snapshot remains unmodified

#### Scenario: Practice
- **WHEN** the courier falls or loses all health in practice
- **THEN** the encounter restarts on the ridge with the current damage tuning

#### Scenario: Reference replay
- **WHEN** the reference inputs run through the Game viewport
- **THEN** the courier lands five hits, finishes with five health and lights the beacon at tick 434
