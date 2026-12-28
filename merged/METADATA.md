# ViceBnB 0.3.0 Handset — Merged Package

## Overview
This merged package combines the runtime, source, and repository metadata for ViceBnB 0.3.0 Handset, a standalone working release for Leonida Local RC6.

## Components

### Runtime (`runtime/`)
- `plugins/ViceBnBReader.asi` — Native plugin
- `scripts/vicebnb.luau`, `vicebnb.png`, `vicebnb_stays.png` — Luau script and assets
- `scripts/lib/vicebnb_host.luau`, `vicebnb_screen.luau` — Library files
- `ViceBnB-README.md` — Runtime-specific instructions

### Source (`source/`)
- `developer/` — Build scripts and source files (art.py, BUILD.txt, fixture.lua, reader.cpp, test.cpp, test.lua)
- `scripts/` — Luau source and assets
- `ViceBnB-README.md` — Source-specific instructions

### Repository (`repo/`)
- `README.md` — Project documentation
- `version.json` — Version metadata

## Installation
See `runtime/ViceBnB-README.md` for installation instructions.

## Build
See `source/developer/BUILD.txt` for build instructions.

## Version
- **Version:** 0.3.0
- **Release Label:** 0.3 Handset
- **Status:** Released
- **Platform:** Windows x64
- **Game:** GTA VI
- **Dependencies:**
  - Leonida Local 1.0.0-rc.6 (required, not bundled)
  - VISE (compatible build with phone_app, vise_helpers, and Luau events, required, not bundled)

## Notes
- The ASI reads Leonida Local RC6 v2 `scripts/.data/tc_estates.json` read-only and sends valid deeds (sites 13–25) through VISE events.
- ViceBnB maintains its own `scripts/.data/vicebnb.json`.
- Pending/uncertain payouts require manual review; do not retry.
- Pause and collect before selling.
- Close phone before character switch.
- No Leonida Local source file modifications or VISE SDK files are distributed.
- This is a **working release** with no independently verified broad compatibility.
