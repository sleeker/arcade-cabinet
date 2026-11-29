// ============================================================================
// cad/cnc_sheet3_profile.scad — LowRider v4 CNC Sheet 3 Through-Cut Profiles
// Sheet: 1200 x 2400 x 18 mm | Bit: 6.35 mm (1/4") compression/downcut
// Run AFTER cnc_sheet3_cp_pockets_8mm.dxf without moving the sheet!
// ============================================================================

include <config.scad>
use <arcade_cabinet_flat_layout.scad>

assert_fits_lowrider_v4([1200, 2400, sheet_thickness], "Sheet 3 Profile");

sheet_panel_extrude(thickness = sheet_thickness, export_2d = export_2d)
    sheet3_profile_2d();
