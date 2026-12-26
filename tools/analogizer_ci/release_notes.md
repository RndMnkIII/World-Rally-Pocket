Unofficial **Analogizer** build of Frazilpop's World Rally core for Analogue Pocket (core version 1.0.1).

## New in v1.0.1-analogizer.3

- The ZIP now creates the two folders you have to fill: `Assets/wrally/common/` (ROMs) and `Assets/analogizer/common/` (`analogizer.bin`).

## Since v1.0.1-analogizer.1

- **YPbPr 480i and 480p** (NTSC scan), in the core menu: *Analog YPbPr* (240p, 480i, 480p). Needs `analogizer.bin` set to YPbPr.
- *YPbPr 480 rate*: **Native** keeps the game at 59.98 Hz, practically NTSC already. **NTSC 59.94** slows the whole core by 0.07 %.
- The core PLL is now fractional and reconfigurable, **also in the default 240p mode**: please report any instability.

## What it adds

- Analog video on the Analogizer adapter at the game's native 15.6 kHz: RGBS, RGsB, YPbPr, Y/C and scandoubler; YPbPr also in 480i/480p.
- SNAC controllers: DB15, NES, SNES, PC Engine, PlayStation (digital and analog) and N64, for the board's two players.

Full guide: [Analogizer.md](https://github.com/RndMnkIII/World-Rally-Pocket/blob/v1.0.1-analogizer.3/Analogizer.md)

## Install

Unzip onto the root of the SD card. It is a separate core (`RndMnkIII.World Rally_Analogizer`) and installs next to the
original one. No ROMs are included: build them as the README describes and keep them in `Assets/wrally/common/`, which
both cores read. **Remove any game cartridge from the Pocket before using this build.** Put `analogizer.bin` (from the
Analogizer Toolbox) in `Assets/analogizer/common/`.

## Status

Pre-release. It is built and checked for timing in GitHub Actions only; it has not been tried on hardware.

Source code: this tag (GPL-3.0).
