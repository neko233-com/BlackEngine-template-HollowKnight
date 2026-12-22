# HUD lettering

The HUD uses [Pixelspace](https://github.com/anistark/pixelspace/tree/90faf9953588f85117f6fe3d1d48126dede1fd52), a 5 × 7 bitmap typeface by Kumar Anirudha.

Copyright 2026 The Pixelspace Project Authors. The original glyphs and the packed font data in [Lettering.wang](../src/Lettering.wang) use the [SIL Open Font License 1.1](../assets/type/OFL.txt). Include this copyright notice and the license when redistributing the font.

The [local source](../assets/type/glyphs.txt) matches the [upstream bitmap file](https://github.com/anistark/pixelspace/blob/90faf9953588f85117f6fe3d1d48126dede1fd52/sources/glyphs.txt). The [upstream license](https://github.com/anistark/pixelspace/blob/90faf9953588f85117f6fe3d1d48126dede1fd52/OFL.txt) accompanies it.

## Character table

`Rows` stores the 95 printable ASCII characters in order from space through tilde. Each group of seven digits represents one glyph from top to bottom. Read each source row left to right, taking `#` as 1 and `.` as 0. Encode the resulting five-bit number with the alphabet `0123456789ABCDEFGHIJKLMNOPQRSTUV`. The renderer reads these constants without opening the source file.

`Label` draws each source pixel as a 2 × 2 square. Each cell advances 14 pixels, including spaces. The ivory foreground is up to 10 pixels wide and 14 pixels high. Allow one extra pixel above and on either side and two below for the shadow. Unsupported characters display as a question mark.
