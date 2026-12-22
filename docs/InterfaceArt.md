# HUD and wing artwork

[Hud.wang](../src/Hud.wang) reads seven PNGs from [assets/ui](../assets/ui/). The artists released all three sets under [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). [Pixelspace](Type.md) supplies the English lettering.

| Artist and original release | Download source | Files used |
| --- | --- | --- |
| 0x72 (Robert) · [16×16 DungeonTileset II](https://0x72.itch.io/dungeontileset-ii) | [lungdart/cowardly_crawler at decf605](https://github.com/lungdart/cowardly_crawler/tree/decf605a3b2271b448d9dc2b10ec818777c6051f/asset/frames) | `ui_heart_full.png`, `ui_heart_empty.png`, `flask_blue.png` and `skull.png` |
| Kenney · [UI Pack – Pixel Adventure 2.0](https://kenney.nl/assets/ui-pack-pixel-adventure) | [nirbhaykwatra/quantum-catastrophe at 429ff54](https://github.com/nirbhaykwatra/quantum-catastrophe/blob/429ff546fbfab313fc4c3f9f63c379fde4335b44/RAW/Sprites/kenney_ui-pack-pixel-adventure.zip) | `tile_0071.png` and `tile_0073.png` from `Tiles/Small tiles/Thin outline/` |
| twiswist · [White wing, 32×32](https://opengameart.org/content/white-wing-32x32) | [Original PNG on OpenGameArt](https://opengameart.org/sites/default/files/wing.png) | `wing.png` |

All seven images retain their original pixels. [CanvasAsset.wang](../src/CanvasAsset.wang) reads the two 2-bit indexed tiles directly and applies the palette and transparency table at load time.

## How the HUD uses the sprites

- Each heart represents 1 HP. The blue cells come in pairs because healing costs 2 energy. A blue flask marks the healing prompt.
- The Watcher has five red health segments. Each segment repeats the six middle columns of Kenney’s red tile between the original beveled ends. The blue tile also shows dash recovery and healing progress.
- The wing uses the upper-right variant of the 64×64 sheet. Its visible rectangle starts at (37, 6) and measures 22×21 pixels. At 3× scale it occupies 66×63 pixels, centered on the pickup.

The source wing has no Git revision. Its SHA-256 is `ed7057e6c8cbd01687ca0dcc919d01d45faf6f93bb009b64bea30fc78a0b0a89`.
