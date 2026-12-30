Unofficial **Analogizer** build of Frazilpop's World Rally core for Analogue Pocket (based on core version 1.0.1).

## New in v1.0.3

- **SNAC analog sticks steer with the X axis only** (PlayStation and N64): up and down on the stick no longer do anything. The D-pad is unchanged.

## What it adds

- Analog video on the Analogizer adapter at the game's native 15.6 kHz: RGBS, RGsB, YPbPr, Y/C and scandoubler; YPbPr also in 480i/480p.
- SNAC controllers: DB15, NES, SNES, PC Engine, PlayStation (digital and analog) and N64, for the board's two players.

Full guide: [Analogizer.md](https://github.com/RndMnkIII/World-Rally-Pocket/blob/v1.0.3/Analogizer.md)

## Install

Unzip onto the root of the SD card. It is a separate core (`RndMnkIII.World Rally_Analogizer`) and installs next to the
original one. No ROMs are included: build them as the README describes and keep them in `Assets/wrally/common/`, which
both cores read. **Remove any game cartridge from the Pocket before using this build.** Put `analogizer.bin` (from the
Analogizer Toolbox) in `Assets/analogizer/common/`.

## Status

Built and checked for timing in GitHub Actions.

Source code: this tag (GPL-3.0).
