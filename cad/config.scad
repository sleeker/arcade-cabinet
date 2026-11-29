// ============================================================================
// cad/config.scad — ArcadeCab Cabinet Plans 2 (Metric / LowRider v4 CNC)
// Reference: https://www.arcadecab.com/CabinetPlans2/CabinetPlans2_Background.html
//
// All dimensions in millimeters (mm) and degrees (°) per workshop/AGENTS.md.
// Original imperial measurements from Cabinet Plans 2 are noted in comments.
// ============================================================================

include <../workshop/scad-libs/workshop.scad>
include <../workshop/scad-libs/cnc_helpers.scad>

// --- Unit Conversion Helper ---
INCH = 25.4;

// --- Material & CNC Parameters (Measure physical sheets with calipers!) ---
sheet_thickness = 18.0;          // Nominal 18 mm (3/4") Birch Ply or MDF (measure before CAM!)
joint_clearance = 0.20;          // Total fit clearance for base dado slot (mm)
tool_dia        = ENDMILL_1_4_IN; // 6.35 mm (1/4") primary CNC endmill
dado_depth      = 9.5;           // 3/8" base dado depth in side panels (mm)
cp_joy_pocket_d = 8.0;           // Underside joystick recess pocket depth (mm)

// --- Export Mode ---
// Override on CLI with `-D export_2d=true` for 1:1 mm DXF/SVG generation.
export_2d = false;

// --- Rendering Quality ---
$fn = export_2d ? 48 : 32;

// --- Controls Hole Sizes (Customizable for Sanwa 30mm vs Happ/IL 28.5mm) ---
button_hole_dia      = 30.0;     // 30 mm for Sanwa OBSF-30 (use 28.5 mm for IL/Happ)
admin_button_dia     = 24.0;     // 24 mm for Start / Coin / Admin buttons (or 30.0 mm)
joystick_shaft_dia   = 24.0;     // Center joystick shaft clearance hole (mm)
joystick_mount_w     = 68.0;     // Underside joystick plate pocket width (mm)
joystick_mount_h     = 98.0;     // Underside joystick plate pocket length (mm)
include_spinner_hole = false;    // Optional center 28.5 mm spinner hole

// ============================================================================
// CABINET PLANS 2 — MASTER DIMENSIONS (mm)
// ============================================================================

// Internal width between the two side panels (20")
cab_inner_w = 20 * INCH;                      // 508.0 mm
cab_outer_w = cab_inner_w + 2 * sheet_thickness; // 544.0 mm (at 18 mm stock)

// Side Panel Profile Vertices (X = depth from back, Y = height from floor)
// Transcribed directly from ArcadeCab Cabinet_Dimensions_NEW.pdf
SIDE_H_TOTAL      = 72.0    * INCH; // 1828.80 mm (72")
SIDE_H_BACK_TOP   = 59.75   * INCH; // 1517.65 mm (59-3/4")
SIDE_X_TOP_REAR   = 18.25   * INCH; //  463.55 mm (27-1/4" - 9")
SIDE_X_TOP_FRONT  = 27.25   * INCH; //  692.15 mm (27-1/4")
SIDE_H_MARQ_BOT   = 64.25   * INCH; // 1631.95 mm (64-1/4")
SIDE_X_SPK_BOT    = 18.875  * INCH; //  479.425 mm (27-1/4" - 8-3/8")
SIDE_H_SPK_BOT    = 58.75   * INCH; // 1492.25 mm (39-7/8" + 18-7/8")
SIDE_X_MON_BOT    = 27.0    * INCH; //  685.80 mm (27")
SIDE_H_MON_BOT    = 39.875  * INCH; // 1012.825 mm (39-7/8")
SIDE_H_CP_SHELF   = 36.0    * INCH; //  914.40 mm (36")
SIDE_X_NOSE_FRONT = 37.5    * INCH; //  952.50 mm (37-1/2")
SIDE_H_NOSE_BOT   = 32.125  * INCH; //  815.975 mm (36" - 3-7/8")
SIDE_X_DOOR_FRONT = 33.0    * INCH; //  838.20 mm (33")
SIDE_H_DOOR_TOP   = 29.875  * INCH; //  758.825 mm (29-7/8")

SIDE_PROFILE_PTS = [
    [0,                 0],
    [0,                 SIDE_H_BACK_TOP],
    [SIDE_X_TOP_REAR,   SIDE_H_TOTAL],
    [SIDE_X_TOP_FRONT,  SIDE_H_TOTAL],
    [SIDE_X_TOP_FRONT,  SIDE_H_MARQ_BOT],
    [SIDE_X_SPK_BOT,    SIDE_H_SPK_BOT],
    [SIDE_X_MON_BOT,    SIDE_H_MON_BOT],
    [SIDE_X_MON_BOT,    SIDE_H_CP_SHELF],
    [SIDE_X_NOSE_FRONT, SIDE_H_CP_SHELF],
    [SIDE_X_NOSE_FRONT, SIDE_H_NOSE_BOT],
    [SIDE_X_DOOR_FRONT, SIDE_H_DOOR_TOP],
    [SIDE_X_DOOR_FRONT, 0]
];

// Base Dado Geometry (inside face of Left & Right Side Panels)
base_dado_top_y      = 3.375 * INCH;          // 85.725 mm (3-3/8" from bottom)
base_dado_inset_back = 0.5   * INCH;          // 12.70 mm (1/2" from back)
base_dado_inset_frnt = 1.25  * INCH;          // 31.75 mm (1-1/4" from front)
base_dado_len        = SIDE_X_DOOR_FRONT - base_dado_inset_back - base_dado_inset_frnt; // 793.75 mm
base_dado_h          = sheet_thickness + joint_clearance; // 18.2 mm

// Individual Plywood Board Dimensions (Cabinet Plans 2 "List of Plywood Boards")
base_w          = cab_inner_w + 2 * dado_depth; // 527.0 mm (~20-3/4")
base_d          = 30.9375 * INCH;               // 785.81 mm (30-15/16")

caster_strip_w  = 4.0     * INCH;               // 101.60 mm (4")
caster_strip_l  = 30.9375 * INCH;               // 785.81 mm (30-15/16")

mon_shelf_w     = cab_inner_w;                  // 508.00 mm (20")
mon_shelf_d     = 14.5    * INCH;               // 368.30 mm (14-1/2")
mon_shelf_y     = 41.5    * INCH;               // 1054.1 mm (adjustable to monitor)

speaker_w       = cab_inner_w;                  // 508.00 mm (20")
speaker_d       = 11.25   * INCH;               // 285.75 mm (11-1/4")
speaker_hole_d  = 115.0;                        // Cutout for 5.25" (133 mm OD) speakers

upper_rear_w    = cab_inner_w;                  // 508.00 mm (20")
upper_rear_l    = 22.125  * INCH;               // 561.98 mm (22-1/8")

back_w          = cab_inner_w;                  // 508.00 mm (20")
back_h          = 31.0    * INCH;               // 787.40 mm (31")

top_w           = cab_inner_w;                  // 508.00 mm (20")
top_d           = 7.9375  * INCH;               // 201.61 mm (7-15/16")

front_strip_w   = cab_inner_w;                  // 508.00 mm (20")
front_strip_d   = 1.0     * INCH;               // 25.40 mm (1")

drawer_base_w   = 19.25   * INCH;               // 488.95 mm (19-1/4")
drawer_base_d   = 16.0    * INCH;               // 406.40 mm (16")
drawer_front_w  = 19.875  * INCH;               // 504.83 mm (19-7/8")
drawer_front_h  = 3.25    * INCH;               // 82.55 mm (3-1/4")

door_w          = 19.75   * INCH;               // 501.65 mm (19-3/4")
door_h          = 29.0    * INCH;               // 736.60 mm (fits cleanly between floor/base & drawer)
coin_cutout_w   = 8.125   * INCH;               // 206.38 mm (Happ Over/Under coin door cutout)
coin_cutout_h   = 10.125  * INCH;               // 257.18 mm
coin_cutout_r   = 16.0;                         // Corner radius (mm)

// Control Panel Dimensions (Cabinet Plans 2 CP Part 1 & 2)
cp_top_w        = 33.0    * INCH;               // 838.20 mm (33")
cp_top_d        = 16.5    * INCH;               // 419.10 mm (16-1/2")
cp_box_w        = 31.4    * INCH;               // 797.56 mm (~31-3/8" outer shell)
cp_box_d        = 13.5    * INCH;               // 342.90 mm (13-1/2")
cp_rear_h       = 4.25    * INCH;               // 107.95 mm (4-1/4")
cp_front_h      = 3.25    * INCH;               // 82.55 mm (3-1/4")
cp_slope_angle  = atan2(cp_rear_h - cp_front_h, cp_box_d); // ~4.2° ergonomic wrist slope
cp_bot_w        = 30.0    * INCH;               // 762.00 mm (30")
cp_bot_d        = 12.0    * INCH;               // 304.80 mm (12")

// Derived Slopes on Side Panel
upper_rear_angle = atan2(SIDE_H_TOTAL - SIDE_H_BACK_TOP, SIDE_X_TOP_REAR); // ~33.9°
speaker_angle    = atan2(SIDE_H_MARQ_BOT - SIDE_H_SPK_BOT, SIDE_X_TOP_FRONT - SIDE_X_SPK_BOT); // ~33.3°
monitor_angle    = atan2(SIDE_X_MON_BOT - SIDE_X_SPK_BOT, SIDE_H_SPK_BOT - SIDE_H_MON_BOT);    // ~23.3°

// Non-Wood Reference Dimensions (Marquee, Glass, Bezel)
marquee_w       = 19.875  * INCH;               // 504.83 mm (19-7/8")
marquee_h       = 7.5     * INCH;               // 190.50 mm (7-1/2")
glass_w         = 19.75   * INCH;               // 501.65 mm (19-3/4")
glass_h         = 22.0    * INCH;               // 558.80 mm (22")
caster_h        = 2.625   * INCH;               // 66.68 mm (2-5/8" total caster height)

// ============================================================================
// COLOR PALETTE (for 3D preview & exploded renders)
// ============================================================================
COL_PLY_SIDE    = [0.16, 0.18, 0.22]; // Satin charcoal/midnight cabinet sides
COL_PLY_LIGHT   = [0.85, 0.72, 0.52]; // Natural birch plywood
COL_PLY_MID     = [0.76, 0.62, 0.43]; // Slightly darker ply for contrast
COL_PLY_DARK    = [0.64, 0.50, 0.34]; // Drawer / base / braces
COL_CP_TOP      = [0.12, 0.14, 0.18]; // Control panel top deck
COL_TMOLD       = [0.08, 0.48, 0.90]; // Classic ArcadeCab blue T-molding
COL_MARQUEE     = [0.95, 0.85, 0.30, 0.85]; // Illuminated marquee plexiglass
COL_GLASS       = [0.25, 0.32, 0.38, 0.35]; // Tinted monitor glass
COL_COIN_DOOR   = [0.10, 0.10, 0.11]; // Black powder-coated coin door
COL_COIN_SLOT   = [0.85, 0.25, 0.10]; // Illuminated orange coin reject buttons
COL_P1          = [0.10, 0.55, 0.95]; // Player 1 blue controls
COL_P2          = [0.90, 0.18, 0.20]; // Player 2 red controls
COL_ADMIN       = [0.95, 0.95, 0.95]; // White start/admin buttons
