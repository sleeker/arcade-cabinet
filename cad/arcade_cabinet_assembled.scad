// ============================================================================
// cad/arcade_cabinet_assembled.scad — MODEL 1: Completed Arcade Cabinet
// ArcadeCab Cabinet Plans 2 (Metric / LowRider v4 CNC)
//
// Coordinate System:
//   X: Cabinet width  (0 = left outside face, cab_outer_w = right outside face)
//   Y: Cabinet depth  (0 = rear edge, +Y = forward toward player)
//   Z: Cabinet height (0 = bottom of side panels, +Z = upward)
// ============================================================================

include <panels.scad>

// Customizer toggles
show_reference_hardware = true;  // Marquee, monitor glass, LCD, coin door, casters, controls
show_t_molding          = true;  // Visual blue T-molding highlight along side edges
show_ghost_envelope     = false; // Optional LowRider v4 reference

// Helper: place the full Control Panel sub-assembly (box + sloped top + controls)
// Local origin: X = centered at 0, Y = 0 at rear of CP box, Z = 0 at bottom of CP box.
module control_panel_assembly(show_hw = true) {
    // CP Bottom
    color(COL_PLY_MID)
        translate([-cp_bot_w / 2, (cp_box_d - cp_bot_d) / 2, 0])
            linear_extrude(height = sheet_thickness)
                cp_bottom_2d();

    // CP Rear Wall
    color(COL_CP_TOP)
        translate([-cp_box_w / 2, sheet_thickness, 0])
            rotate([90, 0, 0])
                linear_extrude(height = sheet_thickness)
                    cp_rear_wall_2d();

    // CP Front Wall
    color(COL_CP_TOP)
        translate([-cp_box_w / 2, cp_box_d, 0])
            rotate([90, 0, 0])
                linear_extrude(height = sheet_thickness)
                    cp_front_wall_2d();

    // CP Left & Right Sloped Sides
    color(COL_CP_TOP) {
        translate([-cp_box_w / 2, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = sheet_thickness)
                    cp_side_wall_2d();
        translate([cp_box_w / 2 - sheet_thickness, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = sheet_thickness)
                    cp_side_wall_2d();
    }

    // Sloped Control Panel Top Deck (tilted forward by cp_slope_angle)
    // Aligns rear edge at (Y = -20, Z = cp_rear_h) sloping down toward player (+Y)
    translate([0, cp_box_d + 45, cp_front_h - 3])
        rotate([-cp_slope_angle, 0, 0])
            translate([-cp_top_w / 2, 0, 0])
                rotate([0, 0, 180])
                    translate([-cp_top_w, 0, 0]) {
                        color(COL_CP_TOP)
                            cp_top_panel_3d();

                        if (show_hw) {
                            // Player 1 & Player 2 Joysticks
                            translate([P1_JOY_POS[0], P1_JOY_POS[1], sheet_thickness])
                                ref_joystick(COL_P1);
                            translate([P2_JOY_POS[0], P2_JOY_POS[1], sheet_thickness])
                                ref_joystick(COL_P2);

                            // Player 1 & Player 2 Action Buttons
                            for (off = P_BUTTON_OFFSETS) {
                                translate([P1_JOY_POS[0] + off[0], P1_JOY_POS[1] + off[1], sheet_thickness])
                                    ref_arcade_button(COL_P1, button_hole_dia);
                                translate([P2_JOY_POS[0] + off[0], P2_JOY_POS[1] + off[1], sheet_thickness])
                                    ref_arcade_button(COL_P2, button_hole_dia);
                            }

                            // Start / Coin / Admin Buttons
                            for (pos = ADMIN_BUTTON_POSITIONS) {
                                translate([pos[0], pos[1], sheet_thickness])
                                    ref_arcade_button(COL_ADMIN, admin_button_dia);
                            }
                        }
                    }
}

module arcade_cabinet_assembled() {
    // 1. Left & Right Side Panels
    color(COL_PLY_SIDE) {
        // Left side (outside at X = 0, inside dado at X = 18)
        rotate([90, 0, 90])
            side_panel_3d(mirror_x = false);
        // Right side (outside at X = cab_outer_w, inside dado at X = cab_outer_w - 18)
        translate([cab_outer_w, 0, 0])
            mirror([1, 0, 0])
                rotate([90, 0, 90])
                    side_panel_3d(mirror_x = false);
    }

    // Optional T-molding visual accent along outer side edges
    if (show_t_molding) {
        color(COL_TMOLD) {
            for (tx = [sheet_thickness / 2 - 1.5, cab_outer_w - sheet_thickness / 2 - 1.5]) {
                translate([tx, 0, 0])
                    rotate([90, 0, 90])
                        linear_extrude(height = 3.0)
                            difference() {
                                offset(r = 1.5) side_panel_outline_2d();
                                side_panel_outline_2d();
                            }
            }
        }
    }

    // 2. Base Panel (seated inside the 9.5 mm side dados)
    color(COL_PLY_DARK)
        translate([sheet_thickness - dado_depth, base_dado_inset_back, base_dado_top_y - sheet_thickness])
            linear_extrude(height = sheet_thickness)
                base_panel_2d();

    // 3. Caster Strips (×2, underneath Base Panel)
    color(COL_PLY_MID) {
        translate([sheet_thickness, base_dado_inset_back, base_dado_top_y - 2 * sheet_thickness])
            linear_extrude(height = sheet_thickness)
                caster_strip_2d();
        translate([cab_outer_w - sheet_thickness - caster_strip_w, base_dado_inset_back, base_dado_top_y - 2 * sheet_thickness])
            linear_extrude(height = sheet_thickness)
                caster_strip_2d();
    }

    // 4. Casters (×4, projecting ~19 mm below Z = 0 per Cabinet Plans 2)
    if (show_reference_hardware) {
        for (cx = [sheet_thickness + caster_strip_w / 2, cab_outer_w - sheet_thickness - caster_strip_w / 2],
             cy = [base_dado_inset_back + 115, base_dado_inset_back + caster_strip_l - 115]) {
            translate([cx, cy, base_dado_top_y - 2 * sheet_thickness])
                ref_caster();
        }
    }

    // 5. Back Panel (upper-mid rear, leaving lower bay open for PC ventilation/access)
    color(COL_PLY_LIGHT)
        translate([sheet_thickness, sheet_thickness, SIDE_H_BACK_TOP - back_h])
            rotate([90, 0, 0])
                linear_extrude(height = sheet_thickness)
                    back_panel_2d();

    // 6. Upper Rear Sloped Panel (outer face flush with sloped rear edge)
    color(COL_PLY_MID)
        translate([sheet_thickness, 0, SIDE_H_BACK_TOP])
            rotate([upper_rear_angle - 90, 0, 0])
                linear_extrude(height = upper_rear_l)
                    square([upper_rear_w, sheet_thickness]);

    // 7. Top Panel
    color(COL_PLY_LIGHT)
        translate([sheet_thickness, SIDE_X_TOP_REAR, SIDE_H_TOTAL - sheet_thickness])
            linear_extrude(height = sheet_thickness)
                top_panel_2d();

    // 8. Speaker Panel (with dual 5.25" speaker cutouts)
    color(COL_PLY_SIDE)
        translate([sheet_thickness, SIDE_X_SPK_BOT, SIDE_H_SPK_BOT])
            rotate([speaker_angle, 0, 0])
                linear_extrude(height = sheet_thickness)
                    speaker_panel_2d();

    // 9. Monitor Shelf
    color(COL_PLY_LIGHT)
        translate([sheet_thickness, 150, mon_shelf_y])
            linear_extrude(height = sheet_thickness)
                monitor_shelf_2d();

    // 10. Front Strip (brace above keyboard drawer)
    color(COL_PLY_MID)
        translate([sheet_thickness, SIDE_X_NOSE_FRONT - 57 - front_strip_d, SIDE_H_CP_SHELF - sheet_thickness])
            linear_extrude(height = sheet_thickness)
                front_strip_2d();

    // 11. Keyboard Drawer (Front + Base)
    color(COL_PLY_SIDE)
        translate([sheet_thickness + (cab_inner_w - drawer_front_w) / 2, SIDE_X_NOSE_FRONT - 12, SIDE_H_NOSE_BOT + 6])
            rotate([90, 0, 0])
                linear_extrude(height = sheet_thickness)
                    drawer_front_2d();
    color(COL_PLY_DARK)
        translate([sheet_thickness + (cab_inner_w - drawer_base_w) / 2, SIDE_X_NOSE_FRONT - 12 - sheet_thickness - drawer_base_d, SIDE_H_NOSE_BOT + 18])
            linear_extrude(height = sheet_thickness)
                drawer_base_2d();

    // 12. Front Door (inset 1/2" from front edge, with Happ coin door cutout)
    door_y = SIDE_X_DOOR_FRONT - 12.7;
    door_x = sheet_thickness + (cab_inner_w - door_w) / 2;
    door_z = 14;
    color(COL_PLY_SIDE)
        translate([door_x, door_y, door_z])
            rotate([90, 0, 0])
                linear_extrude(height = sheet_thickness)
                    front_door_2d();

    // Coin Door Hardware
    if (show_reference_hardware) {
        translate([door_x + (door_w - coin_cutout_w) / 2, door_y, door_z + (door_h - coin_cutout_h) / 2 + 25])
            rotate([90, 0, 0])
                mirror([0, 0, 1])
                    ref_coin_door();
    }

    // 13. Marquee Plexiglass, Monitor Glass, and LCD Monitor
    if (show_reference_hardware) {
        // Illuminated Marquee Plexiglass
        color(COL_MARQUEE)
            translate([sheet_thickness + (cab_inner_w - marquee_w) / 2, SIDE_X_TOP_FRONT - 18, SIDE_H_MARQ_BOT + 3])
                cube([marquee_w, 6, marquee_h]);

        // Tinted Monitor Glass
        color(COL_GLASS)
            translate([sheet_thickness + (cab_inner_w - glass_w) / 2, SIDE_X_MON_BOT - 12, SIDE_H_MON_BOT - 15])
                rotate([monitor_angle, 0, 0])
                    cube([glass_w, 6, glass_h]);

        // LCD Monitor resting on Monitor Shelf
        translate([(cab_outer_w - 460) / 2, 420, mon_shelf_y + sheet_thickness + 20])
            rotate([monitor_angle, 0, 0])
                ref_lcd_monitor();
    }

    // 14. Control Panel Assembly (centered on CP shelf at Z = SIDE_H_CP_SHELF)
    translate([cab_outer_w / 2, SIDE_X_MON_BOT, SIDE_H_CP_SHELF])
        control_panel_assembly(show_hw = show_reference_hardware);
}

arcade_cabinet_assembled();
