# Arcade Cabinet — ArcadeCab Cabinet Plans 2 (OpenSCAD + LowRider v4 CNC)

Parametric OpenSCAD build and **V1 Engineering LowRider v4 CNC** cut files for the classic full-size 2-player upright MAME arcade cabinet based on [ArcadeCab.com — Cabinet Plans 2](https://www.arcadecab.com/CabinetPlans2/CabinetPlans2_Background.html).

- **Finished Dimensions:** `544 mm (W) × 1829 mm (H) × 953 mm (D)` *(overall width `838 mm` across the 2-player control panel)*
- **Sheet Material:** `3 ×` full metric `1200 × 2400 × 18 mm` Birch Plywood or MDF sheets
- **CNC Machine:** V1 Engineering LowRider v4 (`1200 × 2400 mm` envelope, referenced via the [`workshop/`](workshop/) git submodule)
- **Controls & Electronics BOM (Australia):** See [`BOM.md`](BOM.md)

---

## 1. Three OpenSCAD Models

| Model | File | Description | Preview |
| :--- | :--- | :--- | :--- |
| **1. Assembled Cabinet** | [`cad/arcade_cabinet_assembled.scad`](cad/arcade_cabinet_assembled.scad) | Complete cabinet with all 18 wooden panels, base dados, control panel, 2P joysticks & buttons, coin door, marquee, glass, LCD monitor, and casters | [`exports/renders/arcade_cabinet_assembled.png`](exports/renders/arcade_cabinet_assembled.png) |
| **2. Exploded View** | [`cad/arcade_cabinet_exploded.scad`](cad/arcade_cabinet_exploded.scad) | Full exploded assembly (`explode_factor` customizer slider from `0.0` to `1.5`) separating sides, base/casters, rear/top, monitor/speaker/marquee, drawer/door, and control panel | [`exports/renders/arcade_cabinet_exploded.png`](exports/renders/arcade_cabinet_exploded.png) |
| **3. Flat CNC Layout** | [`cad/arcade_cabinet_flat_layout.scad`](cad/arcade_cabinet_flat_layout.scad) | All wooden parts laid flat at `Z = 0`, nested onto three `1200 × 2400 mm` LowRider v4 sheets with `>= 20 mm` margins and `>= 25 mm` part spacing | [`exports/renders/arcade_cabinet_flat_layout.png`](exports/renders/arcade_cabinet_flat_layout.png) |

Shared parametric libraries:
- [`cad/config.scad`](cad/config.scad) — All Cabinet Plans 2 dimensions in `mm`, material thickness (`sheet_thickness`), CNC tool diameter (`6.35 mm` / `1/4"`), and button hole diameters (`30.0 mm` default; set to `28.5 mm` for IL/Happ screw-in buttons).
- [`cad/panels.scad`](cad/panels.scad) — 2D/3D panel definitions, dogbone base dados, speaker cutouts, coin door cutout, control panel 2-player layout, and reference hardware.

---

## 2. LowRider v4 CNC Cut Files (3 × `1200 × 2400 × 18 mm` Sheets)

> **Calipers Check Before CAM:** Measure your actual `18 mm` plywood/MDF sheets with digital calipers, update `sheet_thickness` (and `button_hole_dia` if using `28.5 mm` IL/Happ buttons) in [`cad/config.scad`](cad/config.scad), then regenerate all cut files with:
> ```bash
> ./scripts/export-cad.sh
> ```

All cut files are exported in **1:1 millimeters** as both `.dxf` (`exports/dxf/`) and `.svg` (`exports/svg/`):

### Sheet 1 (`1200 × 2400 × 18 mm`)
- **Step 1 (Pocket — `9.5 mm` deep):** [`exports/dxf/cnc_sheet1_dados_9.5mm.dxf`](exports/dxf/cnc_sheet1_dados_9.5mm.dxf) — Base dado on inside face of Left Side Panel (`6.35 mm` downcut bit, dogboned corners).
- **Step 2 (Through-Cut — `18 mm`):** [`exports/dxf/cnc_sheet1_profile.dxf`](exports/dxf/cnc_sheet1_profile.dxf) — Left Side Panel, Monitor Shelf, Drawer Base, Drawer Front, Front Strip, and 2× Caster Strips (`6.35 mm` compression/downcut bit + `10 × 3.5 mm` holding tabs).

### Sheet 2 (`1200 × 2400 × 18 mm`)
- **Step 1 (Pocket — `9.5 mm` deep):** [`exports/dxf/cnc_sheet2_dados_9.5mm.dxf`](exports/dxf/cnc_sheet2_dados_9.5mm.dxf) — Base dado on inside face of mirrored Right Side Panel (`6.35 mm` downcut bit).
- **Step 2 (Through-Cut — `18 mm`):** [`exports/dxf/cnc_sheet2_profile.dxf`](exports/dxf/cnc_sheet2_profile.dxf) — Right Side Panel (mirrored so inside face is UP), Speaker Panel (dual `Ø 115 mm` speaker cutouts), Top Panel, CP Left & Right Sloped Sides, CP Rear Wall, and CP Front Wall.

### Sheet 3 (`1200 × 2400 × 18 mm`)
- **Step 1 (Pocket — `8.0 mm` deep, Optional):** [`exports/dxf/cnc_sheet3_cp_pockets_8mm.dxf`](exports/dxf/cnc_sheet3_cp_pockets_8mm.dxf) — Underside joystick mounting recesses on the Control Panel Top Deck (place Sheet 3 with CP Top underside facing UP, run this pocket layer first!).
- **Step 2 (Through-Cut — `18 mm`):** [`exports/dxf/cnc_sheet3_profile.dxf`](exports/dxf/cnc_sheet3_profile.dxf) — Base Panel, CP Bottom, Back Panel, Front Door (with centered Happ Over/Under coin door cutout), Upper Rear Panel, and Control Panel Top Deck (with all 2P joystick & button holes).

### Post-CNC Hand-Tool Operations (Per Cabinet Plans 2)
1. **Bevel Cuts (Table Saw / Track Saw):**
   - Speaker Panel front edge: `30°` bevel (for marquee retainer).
   - Upper Rear Panel: `40°` top bevel and `35°` rear bevel.
   - Control Panel Front & Rear Walls: `4°` top bevel to match the sloped deck.
2. **T-Molding Slot (Handheld Router):** Use a `1/16"` (`1.6 mm`) slot-cutting bit centered on the edge of both Side Panels and the Control Panel Top Deck.
3. **Internal Ledgers:** Cut `19 × 19 mm` (`3/4" × 3/4"`) and `19 × 38 mm` (`1×2`) timber cleats from offcuts for hidden internal screw assembly (zero exterior screw holes!).

---

## 3. Workshop Submodule

This project incorporates [`workshop`](https://github.com/sleeker/workshop.git) as a git submodule for machine envelopes (`LOWRIDER_V4_ENVELOPE = [1200, 2400, 80]`) and CNC dogbone helpers (`cnc_helpers.scad`).

If cloning fresh on another machine:
```bash
git clone --recurse-submodules <repo-url>
```
