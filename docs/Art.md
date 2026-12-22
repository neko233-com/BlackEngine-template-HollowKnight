# Lantern Vault art credits

![Opening frame of the moonlit crossing](Vault.png)

The PNG files in the current game come from existing asset packs. The game applies a moonlight palette, compositing, light falloff, flips and frame rotations at runtime. The screenshots in this directory are captures of that build. The earlier generated plates and procedural terrain are no longer used.

| Artwork | Source and terms |
| --- | --- |
| Warrior and flying eye | LuizMelo, [Fantasy Warrior](https://luizmelo.itch.io/fantasy-warrior) and [Monsters Creatures Fantasy](https://luizmelo.itch.io/monsters-creatures-fantasy), CC0. See [strip layout](Actors.md). |
| Moon, mountains, graves and vegetation | Luis Zuno (ansimuz), [GothicVania Cemetery](https://ansimuz.itch.io/gothicvania-cemetery), CC0 |
| Stonework, column, beacon fire | Luis Zuno (ansimuz), GothicVania Church, public domain per the pack's art license |
| Combat, healing and movement effects | SpritePilot, [six CC0 strips](Effects.md) |
| Health, energy and double jump pickup | 0x72, Kenney and twiswist, [CC0 sources](InterfaceArt.md) |
| Game text | Kumar Anirudha, [Pixelspace](Type.md), [SIL OFL 1.1](../assets/type/OFL.txt) |

## Environment source files

- [Cemetery archive](https://opengameart.org/sites/default/files/gothicvania-cemetery-files_1.zip) — SHA-256 `992f3792b49391da4d97c29da47c8f3d2f438ca10d7db03f9a3166d655600871`. [Local PNGs](../assets/Cemetery/) come from `PNG/Environment/` and its `sliced-objects/` folder.
- [Church archive](https://opengameart.org/sites/default/files/gothicvania%20church%20files.zip) — SHA-256 `c4c78b80905022d3325212b58271044bdd4b92d1f7724fe94aee0107ba3c8169`. [Local PNGs](../assets/Church/) come from `ENVIRONMENT/` and `SPRITES/fx/fireball/fireball-spritesheet/`.

Both archives contain `public-license.txt`. The author dedicates the artwork to the public domain for personal and commercial use. The separately credited music, demos and game code are excluded from this distribution. Preserve the font license when redistributing the HUD.

## Unity references

The project implements the simulation and renderer in Wang. These Unity projects informed specific decisions. No Unity source or game builds are bundled.

- [Double Damnation camera](https://github.com/TheYellowArchitect/doubledamnation/blob/3db1f4c2a21e8937e08d366cd9e2af5ed0f1fe5e/Assets/Co-Op%20Prototype/Scripts/Camera/MultipleTargetCamera.cs#L89-L169) considers both players. Our [camera](../src/Camera.wang) frames a fixed arena wide enough for both combatants and eases onto the ridge.
- [Unity Metroidvania platform shadows](https://github.com/kennedyvnak/unity-metroidvania/blob/144ae3a67f4875c139d6769b500d2ba583c9941b/Assets/Scripts/Modules/Graphics/PlatformerShadow.cs#L42-L63) and [movement states](https://github.com/kennedyvnak/unity-metroidvania/blob/144ae3a67f4875c139d6769b500d2ba583c9941b/Assets/Scripts/Modules/Characters/Knight/KnightStates.cs#L108-L200) informed ledge clipping and the separation of ascent, descent and landing.
- [WhythZ's parallax example](https://github.com/WhythZ/Metroidvania/blob/master/Assets/Script/Effect/ParallaxBackground.cs#L24-L29) uses camera displacement. [Sanctuary](../src/Sanctuary.wang) pans the sky, mountains, graveyard and foreground at different rates. Hit shake stays on the combat plane.
