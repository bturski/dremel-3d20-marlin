# Changelog

Notable changes to this guide. Newest first.

## 2026-11-28 (TPU)

- Added a TPU 95A filament preset to the PrusaSlicer bundle: slow feeding (1.5 mm³/s), no retraction, and a feed test before the first print.
- Added an [Other filaments](slicers/prusaslicer.md#other-filaments) section with PETG and TPU guidance.

## 2026-11-28 (review)

A full review of the PrusaSlicer setup against the firmware source, with every preset test-sliced.

- Start G-code no longer retracts after the purge lines. PrusaSlicer retracts again before its first move, so every print started about 0.8 mm of filament short.
- End G-code retracts 1 mm, down from 2 mm. Long retractions before cooling can jam an all-metal hotend.
- Bed outline now leaves out the left 9 mm of the plate, which the nozzle can't fully reach and where the purge lines sit.
- Brim gap set to 0, so the brim is fused to the part and holds corners down.
- Arc fitting off by default. It is untested on this printer.
- Jerk for time estimates lowered to 5, to match the firmware's junction deviation.
- Adhesion advice corrected: print on build tape or painter's tape, not on bare acrylic, and use the slicer's Z offset for fine first layer adjustment.

## 2026-11-28

- PrusaSlicer bundle reworked and checked against PrusaSlicer 2.9.7:
    - Three print presets: 0.12mm DETAIL, 0.20mm QUALITY, 0.28mm DRAFT.
    - Two filament presets: PLA and PETG (PETG needs an all-metal hotend).
    - Better first layer adhesion on the cold bed: 4 mm brim by default, first layer at 15 mm/s and 220 °C, wider first layer lines, and the fan off for 3 layers then ramping up.
    - Retraction shortened to 0.8 mm, which suits both the stock and an all-metal hotend.

## 2026-10-08

- Added [OctoPrint on a Raspberry Pi](addons/octoprint.md): flashing OctoPi, printer profile values, connecting PrusaSlicer and Cura, useful plugins, webcam, and troubleshooting.
- Fixed the PrusaSlicer bundle: added `G92 E0` to the before layer change G-code. Without it, PrusaSlicer refuses to slice when relative E distances are on. Re-import the bundle, or add the line by hand.

## 2026-10-06 (afternoon)

Updated from a real ST-Link recovery on a Coreboard Rev D.

- Added annotated photos of the board: the DMS connector, its solder pads, and the chip legs for SWCLK, SWDIO, NRST, and BOOT0.
- Confirmed that the DMS connector is the SWD socket, and how its pins map to chip legs.
- Added a multimeter check from each ST-Link wire to its chip leg.
- Added STM32 ST-Link Utility as the recommended tool for clone ST-Link V2 sticks.
- Added backing up the bootloader on its own, and the rest of the chip in pieces when a full read crashes.
- Documented the bootloader version, the start screen image names, and how the update flag area is laid out, from a real bootloader backup.
- Added connecting while holding reset, and BOOT0 as a last resort. BOOT0 is confirmed to connect to R212 and R213.

## 2026-10-06

First release.

- Firmware: choosing a build, first install, first setup, updates, going back to stock.
- Slicers: PrusaSlicer and UltiMaker Cura, with importable profiles and shared start and end G-code.
- Troubleshooting: failed flash diagnosis, ST-Link recovery, common print problems.
- Reference: firmware values, downloads, glossary, sources with archive links.
- Tools: a Python firmware encryption tool, a profile generator, style checks, and monthly source archiving.
