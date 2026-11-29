// ============================================================================
// cad/panels.scad — All 2D/3D Wooden Panels & Reference Hardware
// ArcadeCab Cabinet Plans 2 (adapted for LowRider v4 CNC)
// ============================================================================

include <config.scad>

// ============================================================================
// 1. SIDE PANELS & BASE DADO
// ============================================================================

module side_panel_outline_2d() {
    polygon(points = SIDE_PROFILE_PTS);
}

// Base dado pocket (2D footprint in side-panel coordinates, with dogbones)
module side_panel_base_dado_2d() {
    translate([base_dado_inset_back, base_dado_top_y - base_dado_h])
        dogbone_rect_2d(
            size     = [base_dado_len, base_dado_h],
            tool_dia = tool_dia,
            corners  = [true, true, true, true]
        );
}

// 3D Side Panel: Z = 0 is outside face, Z = sheet_thickness is inside face
// (dado is cut from the inside face Z = sheet_thickness down by dado_depth).
module side_panel_3d(mirror_x = false) {
    if (export_2d) {
        if (mirror_x) {
            translate([SIDE_X_NOSE_FRONT, 0]) mirror([1, 0]) side_panel_outline_2d();
        } else {
            side_panel_outline_2d();
        }
    } else {
        difference() {
            linear_extrude(height = sheet_thickness, convexity = 10)
                if (mirror_x) {
                    translate([SIDE_X_NOSE_FRONT, 0]) mirror([1, 0]) side_panel_outline_2d();
                } else {
                    side_panel_outline_2d();
                }
            translate([0, 0, sheet_thickness - dado_depth])
                linear_extrude(height = dado_depth + 1.0, convexity = 6)
                    if (mirror_x) {
                        translate([SIDE_X_NOSE_FRONT, 0]) mirror([1, 0]) side_panel_base_dado_2d();
                    } else {
                        side_panel_base_dado_2d();
                    }
        }
    }
}

// ============================================================================
// 2. STRUCTURAL CROSS PANELS (ALL 18 mm SHEET)
// ============================================================================

module base_panel_2d()        { square([base_w, base_d]); }
module caster_strip_2d()      { square([caster_strip_w, caster_strip_l]); }
module monitor_shelf_2d()     { square([mon_shelf_w, mon_shelf_d]); }
module upper_rear_panel_2d()  { square([upper_rear_w, upper_rear_l]); }
module back_panel_2d()        { square([back_w, back_h]); }
module top_panel_2d()         { square([top_w, top_d]); }
module front_strip_2d()       { square([front_strip_w, front_strip_d]); }
module drawer_base_2d()       { square([drawer_base_w, drawer_base_d]); }
module drawer_front_2d()      { square([drawer_front_w, drawer_front_h]); }

// Speaker Panel with two 5.25" speaker cutouts
module speaker_panel_2d() {
    difference() {
        square([speaker_w, speaker_d]);
        // Centered in viewable lower-front region of speaker board
        for (sx = [speaker_w * 0.30, speaker_w * 0.70]) {
            translate([sx, speaker_d * 0.45])
                circle(d = speaker_hole_d);
        }
    }
}

// Rounded rectangle helper (2D)
module rounded_rect_2d(w, h, r) {
    hull() {
        for (x = [r, w - r], y = [r, h - r])
            translate([x, y]) circle(r = r);
    }
}

// Front Door with centered Happ Over/Under Coin Door cutout
module front_door_2d() {
    difference() {
        square([door_w, door_h]);
        translate([(door_w - coin_cutout_w) / 2, (door_h - coin_cutout_h) / 2 + 25])
            rounded_rect_2d(coin_cutout_w, coin_cutout_h, coin_cutout_r);
    }
}

// ============================================================================
// 3. CONTROL PANEL (TOP DECK + SLOPED SHELL)
// ============================================================================

// Classic 2-player ergonomic curved button coordinates relative to each player's joystick
// (6-button Japanese/American hybrid arc: 2 rows of 3)
P_BUTTON_OFFSETS = [
    [ 92,  -6], // B1 (Bottom-Left)
    [128,   8], // B2 (Bottom-Mid)
    [164,   4], // B3 (Bottom-Right)
    [ 96,  32], // B4 (Top-Left)
    [132,  46], // B5 (Top-Mid)
    [168,  42]  // B6 (Top-Right)
];

// Player joystick centers on CP Top (origin at bottom-left of 838.2 x 419.1 deck)
// Y = 0 is player-facing front edge; Y = cp_top_d is monitor-facing rear edge.
P1_JOY_POS = [145, 200];
P2_JOY_POS = [485, 200];

// Admin / Start / Coin buttons along upper rear strip
ADMIN_BUTTON_POSITIONS = [
    [220, 355], // P1 Start
    [270, 355], // P1 Coin / Select
    [568, 355], // P2 Start
    [618, 355], // P2 Coin / Select
    [419.1, 365] // Center Menu / Exit / Pause
];

// Control Panel Top Deck outer contour (33" x 16-1/2" with gently swept front wings)
module cp_top_outline_2d() {
    r_front = 38;
    r_rear  = 18;
    wing_inset = 22;
    hull() {
        // Front rounded corners (swept slightly wider at player wrists)
        translate([r_front, r_front])                    circle(r = r_front);
        translate([cp_top_w - r_front, r_front])         circle(r = r_front);
        // Subtle front belly bow
        translate([cp_top_w / 2, 18])                    circle(r = 18);
        // Rear corners (slightly tapered inward toward cabinet sides)
        translate([wing_inset + r_rear, cp_top_d - r_rear])            circle(r = r_rear);
        translate([cp_top_w - wing_inset - r_rear, cp_top_d - r_rear]) circle(r = r_rear);
    }
}

// Control Panel Top 2D through-cuts (outline + joysticks + buttons)
module cp_top_panel_2d() {
    difference() {
        cp_top_outline_2d();

        // Player 1 & Player 2 Joystick shaft holes
        translate(P1_JOY_POS) circle(d = joystick_shaft_dia);
        translate(P2_JOY_POS) circle(d = joystick_shaft_dia);

        // Player 1 & Player 2 Action Buttons (6 each)
        for (off = P_BUTTON_OFFSETS) {
            translate([P1_JOY_POS[0] + off[0], P1_JOY_POS[1] + off[1]])
                circle(d = button_hole_dia);
            translate([P2_JOY_POS[0] + off[0], P2_JOY_POS[1] + off[1]])
                circle(d = button_hole_dia);
        }

        // Start, Coin, Admin buttons
        for (pos = ADMIN_BUTTON_POSITIONS) {
            translate(pos) circle(d = admin_button_dia);
        }

        // Optional center spinner hole
        if (include_spinner_hole) {
            translate([cp_top_w / 2, 275]) circle(d = 28.5);
        }
    }
}

// Control Panel underside recessed pockets for joystick mounting plates (8 mm deep)
module cp_top_joystick_pockets_2d() {
    for (jpos = [P1_JOY_POS, P2_JOY_POS]) {
        translate(jpos)
            dogbone_rect_2d(
                size     = [joystick_mount_w, joystick_mount_h],
                tool_dia = tool_dia,
                center   = true
            );
    }
}

module cp_top_panel_3d() {
    if (export_2d) {
        cp_top_panel_2d();
    } else {
        difference() {
            linear_extrude(height = sheet_thickness, convexity = 10)
                cp_top_panel_2d();
            translate([0, 0, -0.5])
                linear_extrude(height = cp_joy_pocket_d + 0.5, convexity = 6)
                    cp_top_joystick_pockets_2d();
        }
    }
}

// Control Panel Box Shell Panels
module cp_bottom_2d()     { square([cp_bot_w, cp_bot_d]); }
module cp_rear_wall_2d()  { square([cp_box_w, cp_rear_h]); }
module cp_front_wall_2d() { square([cp_box_w, cp_front_h]); }

// Sloped Control Panel Side Wall (X = 0 is rear, X = cp_box_d is front)
module cp_side_wall_2d() {
    polygon(points = [
        [0,        0],
        [cp_box_d, 0],
        [cp_box_d, cp_front_h],
        [0,        cp_rear_h]
    ]);
}

// ============================================================================
// 4. NON-WOOD VISUAL REFERENCE HARDWARE (For Assembled & Exploded Views)
// ============================================================================

module ref_arcade_button(col = COL_P1, dia = 30) {
    // Bezel ring
    color([0.12, 0.12, 0.14])
        cylinder(d = dia + 3.5, h = 4.5);
    // Plunger cap
    color(col)
        translate([0, 0, 3.0])
            cylinder(d = dia - 3.5, h = 5.5);
    // Underside barrel + microswitch body
    color([0.15, 0.15, 0.18])
        translate([0, 0, -28])
            cylinder(d = dia - 1.5, h = 28);
}

module ref_joystick(col = COL_P1) {
    // Dust washer
    color([0.08, 0.08, 0.08])
        cylinder(d = 56, h = 2.5);
    // Steel shaft
    color([0.78, 0.80, 0.84])
        cylinder(d = 9, h = 42);
    // Balltop (35 mm Sanwa style)
    color(col)
        translate([0, 0, 48])
            sphere(d = 35);
    // Underside mounting plate & actuator body
    color([0.55, 0.58, 0.62])
        translate([-32, -47, -14])
            cube([64, 94, 4]);
    color([0.18, 0.18, 0.22])
        translate([-24, -24, -46])
            cube([48, 48, 34]);
}

module ref_coin_door() {
    // Outer frame overlapping door cutout
    color(COL_COIN_DOOR) {
        translate([-12, -12, 0])
            cube([coin_cutout_w + 24, coin_cutout_h + 24, 14]);
    }
    // Two illuminated orange coin reject buttons (upper)
    color(COL_COIN_SLOT) {
        translate([coin_cutout_w * 0.30 - 16, coin_cutout_h * 0.68, 12])
            cube([32, 42, 8]);
        translate([coin_cutout_w * 0.70 - 16, coin_cutout_h * 0.68, 12])
            cube([32, 42, 8]);
    }
    // Lower coin return pockets
    color([0.05, 0.05, 0.06]) {
        translate([coin_cutout_w * 0.30 - 18, coin_cutout_h * 0.20, 10])
            cube([36, 40, 6]);
        translate([coin_cutout_w * 0.70 - 18, coin_cutout_h * 0.20, 10])
            cube([36, 40, 6]);
    }
}

module ref_caster() {
    // Top mounting plate
    color([0.65, 0.68, 0.70])
        translate([-30, -30, -5])
            cube([60, 60, 5]);
    // Wheel
    color([0.15, 0.15, 0.17])
        translate([0, 0, -caster_h + 24])
            rotate([0, 90, 0])
                cylinder(d = 48, h = 24, center = true);
}

module ref_lcd_monitor() {
    // 24" 16:9 or 20" 4:3 LCD monitor silhouette
    mon_w = 460;
    mon_h = 345;
    mon_t = 42;
    color([0.10, 0.10, 0.12])
        cube([mon_w, mon_t, mon_h]);
    color([0.04, 0.06, 0.10])
        translate([18, -1, 18])
            cube([mon_w - 36, 2, mon_h - 36]);
}
