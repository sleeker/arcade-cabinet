// ============================================================================
// cad/cnc_sheet1_dados_9.5mm.scad — LowRider v4 CNC Sheet 1 Base Dado (9.5 mm)
// Sheet: 1200 x 2400 x 18 mm | Bit: 6.35 mm (1/4") downcut | Depth: 9.5 mm
// Run FIRST before cnc_sheet1_profile.dxf without moving the sheet!
// ============================================================================

include <config.scad>
use <arcade_cabinet_flat_layout.scad>

assert_fits_lowrider_v4([1200, 2400, sheet_thickness], "Sheet 1 Base Dado");

sheet_panel_extrude(thickness = dado_depth, export_2d = export_2d)
    sheet1_dados_2d();
