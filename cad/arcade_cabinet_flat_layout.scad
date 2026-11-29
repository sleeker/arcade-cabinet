// ============================================================================
// cad/arcade_cabinet_flat_layout.scad — MODEL 3: All Parts Laid Flat (3 Sheets)
// ArcadeCab Cabinet Plans 2 — LowRider v4 CNC Nesting (1200 x 2400 x 18 mm)
//
// Displays all 18 wooden panels laid flat at Z = 0 across three full
// 1200 x 2400 mm metric sheets, with >= 20 mm perimeter margins and >= 25 mm
// part spacing for 6.35 mm (1/4") endmill profile cuts + holding tabs.
// ============================================================================

include <panels.scad>

// Customizer toggles
show_sheet_ghosts = true;   // Transparent 1200 x 2400 mm sheet boundaries
sheet_gap_x       = 150.0;  // Visual spacing between sheets in 3D overview

// Enforce LowRider v4 envelope on all three sheets
assert_fits_lowrider_v4([1200, 2400, sheet_thickness], "Arcade Cabinet Sheet 1 (1200x2400)");
assert_fits_lowrider_v4([1200, 2400, sheet_thickness], "Arcade Cabinet Sheet 2 (1200x2400)");
assert_fits_lowrider_v4([1200, 2400, sheet_thickness], "Arcade Cabinet Sheet 3 (1200x2400)");

// ============================================================================
// SHEET 1: Left Side Panel + Monitor Shelf + Drawer + Front Strip + Casters
// ============================================================================
module sheet1_profile_2d() {
    // 1. Left Side Panel (inside face UP so base dado cuts from top face!)
    translate([20, 20]) side_panel_outline_2d();

    // 2. Monitor Shelf (508 x 368.3)
    translate([20, 1875]) monitor_shelf_2d();

    // 3. Drawer Base (488.95 x 406.4)
    translate([555, 1875]) drawer_base_2d();

    // 4. Drawer Front (504.83 x 82.55)
    translate([20, 2270]) drawer_front_2d();

    // 5. Front Strip (508 x 25.4)
    translate([555, 2310]) front_strip_2d();

    // 6. Caster Strip #1 (101.6 x 785.81)
    translate([1010, 20]) caster_strip_2d();

    // 7. Caster Strip #2 (101.6 x 785.81)
    translate([1010, 835]) caster_strip_2d();
}

module sheet1_dados_2d() {
    // 9.5 mm deep base dado on inside face of Left Side Panel
    translate([20, 20]) side_panel_base_dado_2d();
}

module sheet1_3d() {
    difference() {
        linear_extrude(height = sheet_thickness, convexity = 10)
            sheet1_profile_2d();
        translate([0, 0, sheet_thickness - dado_depth])
            linear_extrude(height = dado_depth + 1.0, convexity = 6)
                sheet1_dados_2d();
    }
}

// ============================================================================
// SHEET 2: Right Side Panel (mirrored) + Speaker + Top + CP Sides/Front/Rear
// ============================================================================
module sheet2_profile_2d() {
    // 8. Right Side Panel (mirrored in X so inside face is UP for dado routing!)
    translate([20 + SIDE_X_NOSE_FRONT, 20]) mirror([1, 0]) side_panel_outline_2d();

    // 9. Speaker Panel (508 x 285.75, with dual 5.25" cutouts)
    translate([20, 1875]) speaker_panel_2d();

    // 10. Top Panel (508 x 201.61)
    translate([555, 1875]) top_panel_2d();

    // 11. CP Left Sloped Side (342.9 x 107.95)
    translate([20, 2190]) cp_side_wall_2d();

    // 12. CP Right Sloped Side (342.9 x 107.95)
    translate([390, 2190]) cp_side_wall_2d();

    // 13. CP Rear Wall (rotated 90° -> 107.95 x 797.56)
    translate([1010 + cp_rear_h, 20]) rotate([0, 0, 90]) cp_rear_wall_2d();

    // 14. CP Front Wall (rotated 90° -> 82.55 x 797.56)
    translate([1010 + cp_front_h, 845]) rotate([0, 0, 90]) cp_front_wall_2d();
}

module sheet2_dados_2d() {
    // 9.5 mm deep base dado on inside face of Right Side Panel (mirrored)
    translate([20 + SIDE_X_NOSE_FRONT, 20]) mirror([1, 0]) side_panel_base_dado_2d();
}

module sheet2_3d() {
    difference() {
        linear_extrude(height = sheet_thickness, convexity = 10)
            sheet2_profile_2d();
        translate([0, 0, sheet_thickness - dado_depth])
            linear_extrude(height = dado_depth + 1.0, convexity = 6)
                sheet2_dados_2d();
    }
}

// ============================================================================
// SHEET 3: Base + CP Bottom + Back + Front Door + Upper Rear + CP Top Deck
// ============================================================================
module sheet3_profile_2d() {
    // 15. Base Panel (rotated 90° -> 785.81 x 527.0)
    translate([20 + base_d, 20]) rotate([0, 0, 90]) base_panel_2d();

    // 16. CP Bottom (rotated 90° -> 304.8 x 762.0)
    translate([835 + cp_bot_d, 20]) rotate([0, 0, 90]) cp_bottom_2d();

    // 17. Back Panel (rotated 90° -> 787.4 x 508.0)
    translate([20 + back_h, 575]) rotate([0, 0, 90]) back_panel_2d();

    // 18. Front Door with Coin Door Cutout (501.65 x 736.6)
    translate([20, 1110]) front_door_2d();

    // 19. Upper Rear Panel (508 x 561.98)
    translate([555, 1110]) upper_rear_panel_2d();

    // 20. Control Panel Top Deck (838.2 x 419.1, with all joystick & button holes)
    translate([20, 1920]) cp_top_panel_2d();
}

module sheet3_cp_pockets_2d() {
    // 8 mm deep underside joystick mounting pockets on Control Panel Top Deck
    // Note: Cut with CP Top sheet face-down (or run as separate flipped setup)
    translate([20, 1920]) cp_top_joystick_pockets_2d();
}

module sheet3_3d() {
    difference() {
        linear_extrude(height = sheet_thickness, convexity = 10)
            sheet3_profile_2d();
        translate([0, 0, sheet_thickness - cp_joy_pocket_d])
            linear_extrude(height = cp_joy_pocket_d + 1.0, convexity = 6)
                sheet3_cp_pockets_2d();
    }
}

// ============================================================================
// COMBINED 3-SHEET FLAT LAYOUT OVERVIEW
// ============================================================================
module all_sheets_flat_layout() {
    // Sheet 1
    color(COL_PLY_LIGHT) sheet1_3d();
    if (show_sheet_ghosts && !export_2d)
        translate([0, 0, -2]) ghost_lowrider_sheet([1200, 2400], 2);

    // Sheet 2
    translate([1200 + sheet_gap_x, 0, 0]) {
        color(COL_PLY_MID) sheet2_3d();
        if (show_sheet_ghosts && !export_2d)
            translate([0, 0, -2]) ghost_lowrider_sheet([1200, 2400], 2);
    }

    // Sheet 3
    translate([2 * (1200 + sheet_gap_x), 0, 0]) {
        color(COL_PLY_LIGHT) sheet3_3d();
        if (show_sheet_ghosts && !export_2d)
            translate([0, 0, -2]) ghost_lowrider_sheet([1200, 2400], 2);
    }
}

// Only render the full 3-sheet overview when this file is opened directly
// (CNC wrapper files `use <arcade_cabinet_flat_layout.scad>` instead).
all_sheets_flat_layout();
