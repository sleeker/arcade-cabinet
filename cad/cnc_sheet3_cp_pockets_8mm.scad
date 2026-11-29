// ============================================================================
// cad/cnc_sheet3_cp_pockets_8mm.scad — LowRider v4 CNC Sheet 3 CP Underside Pockets
// Sheet: 1200 x 2400 x 18 mm | Bit: 6.35 mm (1/4") downcut | Depth: 8.0 mm
// Place Sheet 3 with the UNDERSIDE of the Control Panel Top facing UP,
// run this pocket layer FIRST, then run cnc_sheet3_profile.dxf!
// ============================================================================

include <config.scad>
use <arcade_cabinet_flat_layout.scad>

assert_fits_lowrider_v4([1200, 2400, sheet_thickness], "Sheet 3 CP Pockets");

sheet_panel_extrude(thickness = cp_joy_pocket_d, export_2d = export_2d)
    sheet3_cp_pockets_2d();
