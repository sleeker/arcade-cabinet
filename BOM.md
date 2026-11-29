# Bill of Materials (BOM) — Controls & Electronics (Australia)

All components below are chosen for **direct Australian availability** from local AU arcade and electronics suppliers (no slow US-only freight), sized for the **ArcadeCab Cabinet Plans 2** 2-player upright build (`18 mm` wood control panel).

> **Important `18 mm` Wood Panel Note:** Standard snap-in Sanwa OBSF-30 buttons are designed for `2–4 mm` metal panels and **will not lock** into `18 mm` plywood. Use **long-stem screw-in arcade buttons** (`28.5 mm` IL/Happ/Goldleaf or `30 mm` long-stem screw-in) and set `button_hole_dia` in [`cad/config.scad`](cad/config.scad) (`28.5` for IL/Happ or `30.0` for 30 mm screw-in) before running `./scripts/export-cad.sh`.

---

## 1. Joysticks, Buttons & Control Panel Hardware

| Category | Item | Spec / Compatibility | Qty | Recommended AU Suppliers | Est. AUD |
| :--- | :--- | :--- | :---: | :--- | :---: |
| **Joysticks (Option A — Classic Arcade / Best for 18 mm Wood)** | **Industrias Lorenzo (IL) Eurojoystick 2** or **Happ Competition 8-Way** | Long-shaft bat-top, Cherry/Zippy microswitches, `Ø 24 mm` shaft hole, fits `18 mm` wood cleanly with `8 mm` underside pocket | 2 | [Austin Amusements](https://www.austinamusements.com.au/), [OzStick](https://www.ozstick.com.au/) | ~$45–$55 ea |
| **Joysticks (Option B — Japanese Ball-Top)** | **Sanwa JLF-TP-8YT / JLX-TP-8YT** + **Shaft Extender** | 8-way ball-top (`35 mm` blue P1 + red P2); requires `8 mm` underside pocket (`cnc_sheet3_cp_pockets_8mm.dxf`) or a `15 mm` shaft extender for `18 mm` ply | 2 | [Pincade](https://www.pincade.com.au/), [CQB Arcade](https://www.cqbarcade.com/), [Austin Amusements](https://www.austinamusements.com.au/) | ~$45–$60 ea |
| **Player Action Buttons (18 mm Wood)** | **IL PSL-L Long-Stem Concave / Convex Screw-In Pushbuttons** (with `4.8 mm` microswitches) | `28.5 mm` mounting hole, long threaded barrel for `18 mm` ply (6× Blue P1 + 6× Red P2) — *update `button_hole_dia = 28.5` in `cad/config.scad`* | 12 | [Austin Amusements](https://www.austinamusements.com.au/), [OzStick](https://www.ozstick.com.au/) | ~$3.50–$5 ea |
| **Alternative 30 mm Buttons** | **30 mm Long-Stem Screw-In Arcade Buttons** (Goldleaf / Crown / Baolian LED) | `30.0 mm` mounting hole (matches default `button_hole_dia = 30.0` in `cad/config.scad`) | 12 | [Pincade](https://www.pincade.com.au/), [Arcade Revival](https://www.arcaderevival.com.au/) | ~$3–$6 ea |
| **Start, Coin & Admin Buttons** | **Long-Stem Screw-In Pushbuttons** (P1 Start, P2 Start, P1 Coin, P2 Coin, Menu/Exit) | `24 mm` (default `admin_button_dia = 24.0`) or `28.5 mm` matching player buttons; white or P1/P2 icon caps | 5 | [Austin Amusements](https://www.austinamusements.com.au/), [OzStick](https://www.ozstick.com.au/), [Pincade](https://www.pincade.com.au/) | ~$4–$6 ea |
| **Joystick Mounting Hardware** | **M4 / M5 × 25 mm Carriage Bolts + Washers + Nyloc Nuts** (or T-nuts) | Countersunk/hidden under CP vinyl overlay so no bolt heads show on top | 8 sets | Bunnings / Jaycar | ~$10 |

---

## 2. USB Controller / Encoder Interface

Choose **one** of the following depending on your host system (PC / Batocera / MAME vs Raspberry Pi / Console):

| Tier | Controller / Encoder | Why Choose It | Qty | Recommended AU Suppliers | Est. AUD |
| :--- | :--- | :--- | :---: | :--- | :---: |
| **Recommended (Best for MAME / PC)** | **Ultimarc I-PAC 2** (32-input USB Keyboard/Gamepad Encoder) | Official Cabinet Plans 2 encoder! 32 dedicated lag-free inputs (handles 2P joysticks + 12 action + 5 admin + 2 coin door switches on **one** board), built-in Shift key support | 1 | [OzStick](https://www.ozstick.com.au/) *(Official AU Ultimarc Distributor)*, [Pincade](https://www.pincade.com.au/), [Austin Amusements](https://www.austinamusements.com.au/) | ~$75–$90 |
| **Budget Plug-and-Play** | **2-Player Zero Delay USB Arcade Encoder Kit** (2× PCBs + USB cables + pre-crimped looms) | Cheapest plug-and-play USB gamepad option for Raspberry Pi / RetroPie / Batocera; check spade terminal size (`4.8 mm` for IL/Happ vs `2.8 mm` for Sanwa) | 1 kit (2 boards) | [Arcade Revival](https://www.arcaderevival.com.au/), [Austin Amusements](https://www.austinamusements.com.au/) | ~$35–$50 |
| **Multi-Console / Tournament** | **Brook Zero-Pi Fighting Board** or **Brook Universal Fighting Board** | Ultra-low latency if connecting consoles (Switch/PS/Xbox) in addition to PC | 2 (1 per player) | [Pincade](https://www.pincade.com.au/), [Austin Amusements](https://www.austinamusements.com.au/) | ~$55–$140 ea |

---

## 3. Wiring, Coin Door, Audio & Marquee Electronics

| Category | Item | Specification | Qty | Recommended AU Suppliers | Est. AUD |
| :--- | :--- | :--- | :---: | :--- | :---: |
| **Control Panel Wiring Loom** | **Pre-Crimped Daisy-Chain Ground + Switch Harness** (`4.8 mm` for IL/Happ or `2.8 mm` for Sanwa) | Saves hours of crimping; matches I-PAC 2 screw terminals or Zero Delay JST headers | 1–2 sets | [OzStick](https://www.ozstick.com.au/), [Austin Amusements](https://www.austinamusements.com.au/), [Pincade](https://www.pincade.com.au/) | ~$25–$40 |
| **Coin Door** | **2-Slot Over/Under Arcade Coin Door** (Happ-style, `206 × 257 mm` cutout) | Includes dual illuminated coin reject buttons & microswitches wired directly to I-PAC 2 Coin 1 / Coin 2 inputs | 1 | [Austin Amusements](https://www.austinamusements.com.au/), [OzStick](https://www.ozstick.com.au/) | ~$95–$130 |
| **Cabinet Speakers** | **5.25" (133 mm) Coaxial Speakers + Plain Black Grilles** | Matches `Ø 115 mm` CNC cutouts in `speaker_panel_2d()` | 1 pair | [Jaycar](https://www.jaycar.com.au/) (e.g. Response 5.25" speakers), Supercheap Auto | ~$35–$55 |
| **Audio Amplifier** | **12V Mini 2-Channel Stereo Amplifier** (e.g., Lepy LP-2020A / PAM8610 / Jaycar AA0478) | Mounts inside cabinet behind coin door for easy volume adjustment; `3.5 mm` AUX input from PC/Pi | 1 | [Jaycar](https://www.jaycar.com.au/), Amazon AU | ~$35–$55 |
| **12V Power Supply** | **12V DC 3A–5A Power Supply** (Australian RCM-approved plugpack) | Powers mini audio amp, LED marquee backlight, and coin door 12V LEDs | 1 | [Jaycar](https://www.jaycar.com.au/), [Core Electronics](https://core-electronics.com.au/) | ~$30–$45 |
| **Marquee Backlight** | **12V Cool-White LED Strip Light (1 m)** | Mounted behind `505 × 190 mm` acrylic marquee; runs cooler and draws less power than the original fluorescent tube | 1 | [Jaycar](https://www.jaycar.com.au/), Bunnings | ~$20–$30 |
| **T-Molding (Optional Trim)** | **`18 mm` (or `3/4"` / `19 mm`) Blue Smooth Arcade T-Molding** | ~12 m (40 ft) covers both side panels + control panel top edge | 12 m | [Austin Amusements](https://www.austinamusements.com.au/), [OzStick](https://www.ozstick.com.au/), [Pincade](https://www.pincade.com.au/) | ~$40–$55 |
| **Compute & Display** | **Mini PC / Refurbished Optiplex / Raspberry Pi 5** + **22"–24" IPS Monitor** | Cabinet inner width is `508 mm` (`20"`) — verify monitor bezel width `<= 504 mm` (most 22" 16:9 or 19"–20" 4:3 monitors fit cleanly!) | 1 | [Core Electronics](https://core-electronics.com.au/), Umart, Scorptec, Officeworks | Varies |

---

## 4. Estimated Controls & Electronics Budget (AUD)

| Build Style | Approximate Total (Controls + Encoder + Coin Door + Audio + Lighting) |
| :--- | :--- |
| **Budget (Zero Delay 2P Kit + Long-Stem Buttons, no Coin Door)** | **~$220 – $290 AUD** |
| **Classic Cabinet Plans 2 Spec (IL/Sanwa + Ultimarc I-PAC 2 + Coin Door + Audio + Marquee LED + T-Molding)** | **~$450 – $590 AUD** |

*(Excludes sheet timber, PC/Pi, and monitor. Prices are approximate AU retail estimates and may vary.)*
