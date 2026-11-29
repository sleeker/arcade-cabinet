// ============================================================================
// cad/arcade_cabinet_exploded.scad — MODEL 2: Exploded Assembly View
// ArcadeCab Cabinet Plans 2 (Metric / LowRider v4 CNC)
//
// Adjust `explode_factor` (0.0 = assembled, 1.0 = default exploded, 1.5 = wide)
// ============================================================================

include <panels.scad>

explode_factor          = 1.0;  // Master explosion multiplier
show_reference_hardware = true; // Include marquee, glass, coin door, controls, casters

e = explode_factor;

module arcade_cabinet_exploded() {
    // 1. Left & Right Side Panels (explode outward along -X and +X)
    color(COL_PLY_SIDE) {
        translate([-260 * e, 0, 0])
            rotate([90, 0, 90])
                side_panel_3d(mirror_x = false);

        translate([cab_outer_w + 260 * e, 0, 0])
            mirror([1, 0, 0])
                rotate([90, 0, 90])
                    side_panel_3d(mirror_x = false);
    }

    // 2. Base Panel (explode slightly down along -Z)
    color(COL_PLY_DARK)
        translate([sheet_thickness - dado_depth, base_dado_inset_back, base_dado_top_y - sheet_thickness - 140 * e])
            linear_extrude(height = sheet_thickness)
                base_panel_2d();

    // 3. Caster Strips (explode further down along -Z)
    color(COL_PLY_MID) {
        translate([sheet_thickness, base_dado_inset_back, base_dado_top_y - 2 * sheet_thickness - 230 * e])
            linear_extrude(height = sheet_thickness)
                caster_strip_2d();
        translate([cab_outer_w - sheet_thickness - caster_strip_w, base_dado_inset_back, base_dado_top_y - 2 * sheet_thickness - 230 * e])
            linear_extrude(height = sheet_thickness)
                caster_strip_2d();
    }

    // 4. Casters (explode below caster strips)
    if (show_reference_hardware) {
        for (cx = [sheet_thickness + caster_strip_w / 2, cab_outer_w - sheet_thickness - caster_strip_w / 2],
             cy = [base_dado_inset_back + 115, base_dado_inset_back + caster_strip_l - 115]) {
            translate([cx, cy, base_dado_top_y - 2 * sheet_thickness - 310 * e])
                ref_caster();
        }
    }

    // 5. Back Panel (explode rearward along -Y)
    color(COL_PLY_LIGHT)
        translate([sheet_thickness, sheet_thickness - 220 * e, SIDE_H_BACK_TOP - back_h])
            rotate([90, 0, 0])
                linear_extrude(height = sheet_thickness)
                    back_panel_2d();

    // 6. Upper Rear Sloped Panel (explode rear-upward)
    color(COL_PLY_MID)
        translate([sheet_thickness, -180 * e, SIDE_H_BACK_TOP + 160 * e])
            rotate([upper_rear_angle - 90, 0, 0])
                linear_extrude(height = upper_rear_l)
                    square([upper_rear_w, sheet_thickness]);

    // 7. Top Panel (explode upward along +Z)
    color(COL_PLY_LIGHT)
        translate([sheet_thickness, SIDE_X_TOP_REAR, SIDE_H_TOTAL - sheet_thickness + 200 * e])
            linear_extrude(height = sheet_thickness)
                top_panel_2d();

    // 8. Marquee Plexiglass (explode forward along +Y)
    if (show_reference_hardware) {
        color(COL_MARQUEE)
            translate([sheet_thickness + (cab_inner_w - marquee_w) / 2, SIDE_X_TOP_FRONT - 18 + 200 * e, SIDE_H_MARQ_BOT + 3 + 40 * e])
                cube([marquee_w, 6, marquee_h]);
    }

    // 9. Speaker Panel (explode forward-upward)
    color(COL_PLY_SIDE)
        translate([sheet_thickness, SIDE_X_SPK_BOT + 130 * e, SIDE_H_SPK_BOT + 40 * e])
            rotate([speaker_angle, 0, 0])
                linear_extrude(height = sheet_thickness)
                    speaker_panel_2d();

    // 10. Monitor Shelf & LCD Monitor
    color(COL_PLY_LIGHT)
        translate([sheet_thickness, 150 - 60 * e, mon_shelf_y])
            linear_extrude(height = sheet_thickness)
                monitor_shelf_2d();

    if (show_reference_hardware) {
        translate([(cab_outer_w - 460) / 2, 420 + 60 * e, mon_shelf_y + sheet_thickness + 40 * e])
            rotate([monitor_angle, 0, 0])
                ref_lcd_monitor();

        // Tinted Monitor Glass (explode forward)
        color(COL_GLASS)
            translate([sheet_thickness + (cab_inner_w - glass_w) / 2, SIDE_X_MON_BOT - 12 + 240 * e, SIDE_H_MON_BOT - 15 + 40 * e])
                rotate([monitor_angle, 0, 0])
                    cube([glass_w, 6, glass_h]);
    }

    // 11. Front Strip (explode forward slightly)
    color(COL_PLY_MID)
        translate([sheet_thickness, SIDE_X_NOSE_FRONT - 57 - front_strip_d + 160 * e, SIDE_H_CP_SHELF - sheet_thickness])
            linear_extrude(height = sheet_thickness)
                front_strip_2d();

    // 12. Keyboard Drawer (explode forward along +Y)
    color(COL_PLY_SIDE)
        translate([sheet_thickness + (cab_inner_w - drawer_front_w) / 2, SIDE_X_NOSE_FRONT - 12 + 300 * e, SIDE_H_NOSE_BOT + 6])
            rotate([90, 0, 0])
                linear_extrude(height = sheet_thickness)
                    drawer_front_2d();
    color(COL_PLY_DARK)
        translate([sheet_thickness + (cab_inner_w - drawer_base_w) / 2, SIDE_X_NOSE_FRONT - 12 - sheet_thickness - drawer_base_d + 220 * e, SIDE_H_NOSE_BOT + 18])
            linear_extrude(height = sheet_thickness)
                drawer_base_2d();

    // 13. Front Door & Coin Door (explode forward along +Y)
    door_y = SIDE_X_DOOR_FRONT - 12.7 + 220 * e;
    door_x = sheet_thickness + (cab_inner_w - door_w) / 2;
    door_z = 14;
    color(COL_PLY_SIDE)
        translate([door_x, door_y, door_z])
            rotate([90, 0, 0])
                linear_extrude(height = sheet_thickness)
                    front_door_2d();

    if (show_reference_hardware) {
        translate([door_x + (door_w - coin_cutout_w) / 2, door_y + 150 * e, door_z + (door_h - coin_cutout_h) / 2 + 25])
            rotate([90, 0, 0])
                mirror([0, 0, 1])
                    ref_coin_door();
    }

    // 14. Control Panel Sub-Assembly (exploded into box, sloped top, and controls)
    translate([cab_outer_w / 2, SIDE_X_MON_BOT + 260 * e, SIDE_H_CP_SHELF + 70 * e]) {
        // CP Bottom
        color(COL_PLY_MID)
            translate([-cp_bot_w / 2, (cp_box_d - cp_bot_d) / 2, -90 * e])
                linear_extrude(height = sheet_thickness)
                    cp_bottom_2d();

        // CP Rear Wall
        color(COL_CP_TOP)
            translate([-cp_box_w / 2, sheet_thickness - 70 * e, 0])
                rotate([90, 0, 0])
                    linear_extrude(height = sheet_thickness)
                        cp_rear_wall_2d();

        // CP Front Wall
        color(COL_CP_TOP)
            translate([-cp_box_w / 2, cp_box_d + 70 * e, 0])
                rotate([90, 0, 0])
                    linear_extrude(height = sheet_thickness)
                        cp_front_wall_2d();

        // CP Left & Right Sloped Sides
        color(COL_CP_TOP) {
            translate([-cp_box_w / 2 - 90 * e, 0, 0])
                rotate([90, 0, 90])
                    linear_extrude(height = sheet_thickness)
                        cp_side_wall_2d();
            translate([cp_box_w / 2 - sheet_thickness + 90 * e, 0, 0])
                rotate([90, 0, 90])
                    linear_extrude(height = sheet_thickness)
                        cp_side_wall_2d();
        }

        // Control Panel Top Deck (explodes upward)
        translate([0, cp_box_d + 45, cp_front_h - 3 + 130 * e])
            rotate([-cp_slope_angle, 0, 0])
                translate([-cp_top_w / 2, 0, 0])
                    rotate([0, 0, 180])
                        translate([-cp_top_w, 0, 0]) {
                            color(COL_CP_TOP)
                                cp_top_panel_3d();

                            if (show_reference_hardware) {
                                // Joysticks & Buttons lift slightly above deck
                                translate([0, 0, sheet_thickness + 85 * e]) {
                                    translate(P1_JOY_POS) ref_joystick(COL_P1);
                                    translate(P2_JOY_POS) ref_joystick(COL_P2);

                                    for (off = P_BUTTON_OFFSETS) {
                                        translate([P1_JOY_POS[0] + off[0], P1_JOY_POS[1] + off[1]])
                                            ref_arcade_button(COL_P1, button_hole_dia);
                                        translate([P2_JOY_POS[0] + off[0], P2_JOY_POS[1] + off[1]])
                                            ref_arcade_button(COL_P2, button_hole_dia);
                                    }

                                    for (pos = ADMIN_BUTTON_POSITIONS) {
                                        translate(pos)
                                            ref_arcade_button(COL_ADMIN, admin_button_dia);
                                    }
                                }
                            }
                        }
    }
}

arcade_cabinet_exploded();
