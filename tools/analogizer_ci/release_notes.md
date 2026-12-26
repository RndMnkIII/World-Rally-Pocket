Unofficial **Analogizer** build of Frazilpop's World Rally core for Analogue Pocket (core version 1.0.1).

## New in v1.0.1-analogizer.4

- Fixes analogizer.2 and .3, which did not start ("Core not ready to run"): the original core PLL is back.
- **YPbPr 480i and 480p**, in the core menu: *Analog YPbPr* (240p, 480i, 480p), at the game's own refresh rate. Needs `analogizer.bin` set to YPbPr.
- The ZIP creates the folders `Assets/wrally/common/` and `Assets/analogizer/common/`.

## What it adds

- Analog video on the Analogizer adapter at the game's native 15.6 kHz: RGBS, RGsB, YPbPr, Y/C and scandoubler; YPbPr also in 480i/480p.
- SNAC controllers: DB15, NES, SNES, PC Engine, PlayStation (digital and analog) and N64, for the board's two players.

Full guide: [Analogizer.md](https://github.com/RndMnkIII/World-Rally-Pocket/blob/v1.0.1-analogizer.4/Analogizer.md)

## Install

Unzip onto the root of the SD card. It is a separate core (`RndMnkIII.World Rally_Analogizer`) and installs next to the
original one. No ROMs are included: build them as the README describes and keep them in `Assets/wrally/common/`, which
both cores read. **Remove any game cartridge from the Pocket before using this build.** Put `analogizer.bin` (from the
Analogizer Toolbox) in `Assets/analogizer/common/`.

## Status

Pre-release. It is built and checked for timing in GitHub Actions only; it has not been tried on hardware.

Source code: this tag (GPL-3.0).
