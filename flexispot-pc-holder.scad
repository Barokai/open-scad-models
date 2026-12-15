// PC holder for the right leg of a FlexiSpot E7 Flow desk on casters
//
// The PC hangs on the desk and rolls along with it; nothing touches the floor.
// Two arms are clamped around the horizontal foot, one behind and one in front of
// the column. Each arm reaches under the foot, and a cap over the foot is
// screwed down onto it. The PC stands on the arms with its own feet.
// At the top, a bracket is clamped around the fixed part of the column. Its
// ledge reaches over the top edge of the PC, and one Velcro loop runs through
// the bracket and around the PC. It keeps the PC from leaning away and takes
// load off the arms.
//
// Parts: 2 arms, 2 caps, top bracket, counter-clamp.
// Hardware: 4 x M5x40 (arms), 2 x M5x25 (bracket), 6 x M5 nuts, 25 mm Velcro
// strap (the length is echoed when rendering), thin rubber or felt pads.
//
// Coordinates (mm): origin on the floor below the centre of the column.
// X to the right (the PC is on the left, -X), Y to the back (front of the desk
// and of the PC at -Y), Z up.
//
// Values marked PLACEHOLDER are estimated from photos. Check them first.

/* [View] */
view = "print"; // [print, assembly, arm_rear, arm_front, cap_rear, cap_front, bracket, counter_clamp, nut_test]
// Show desk leg, casters, PC and strap in the assembly view
show_ghosts = true;

/* [Desk leg] */
col_x = 70;         // column, left to right (70 x 70 mm according to the plans)
col_y = 70;         // column, front to back
col_fixed_h = 520;  // height of the fixed (outer) column tube above the foot
foot_w = 85;        // width of the horizontal foot
foot_z = 70;        // PLACEHOLDER: underside of the foot above the floor
foot_rear = 234;    // PLACEHOLDER: foot length behind the column (total 680 mm according to the plans)
foot_front = 376;   // PLACEHOLDER: foot length in front of the column
// The foot gets thinner towards its ends. Thickness at the two edges of each
// clamp; the distances are from the face of the column.
foot_rear_at = [66, 108];   // clamp position behind the column
foot_rear_t = [25, 22];     // PLACEHOLDER: foot thickness there
foot_front_at = [212, 254]; // clamp position in front of the column
foot_front_t = [20.5, 18.2];  // measured on the mounted desk: 20.5 at 212 mm, 17.5 at 267 mm
// The underside is not flat: the middle sits higher than the two long edges.
// Foot thickness and foot_z are measured at the edges.
foot_recess = 5;    // how much higher the flat middle of the underside is
foot_rim = 10;      // PLACEHOLDER: the step up to the middle lies within this distance from each long edge

/* [Casters] */
caster_in = 59;     // PLACEHOLDER: caster stem to the end of the foot
caster_sweep = 62;  // PLACEHOLDER: radius the caster needs to swivel

/* [PC] */
pc_w = 210;
pc_d = 470;
pc_h = 450;         // including its feet
pc_foot_h = 12;     // PLACEHOLDER: height of the PC's own feet
pc_feet_in = 60;    // PLACEHOLDER: the PC's feet lie within this distance from its front/rear edge

/* [Arms and caps] */
arm_len = 290;      // fits diagonally on a 256 x 256 mm bed
arm_t = 24;         // thickness of the arms
lip_t = 6;          // thickness of the edges that keep the PC on the arms
lip_over = 10;      // how far they reach up past the PC's underside
corner_l = 40;      // length of the front/rear edges; the middle stays open for the dust filter
cap_t = 6;          // cap top and wall-side leg
cap_leg = 16;       // cap leg on the PC side, holds the screws
cap_relief = 4;     // taper inside the cap leg, so the cap can be hooked on and swung down
cap_hook = 8;       // how far the cap grips below the foot on the wall side
hook_play = 2;      // extra room above the hook, so the cap goes on even if the foot is thicker than set;
                    // the screws clamp the foot, the hook only keeps the cap from swinging up
foot_fit = 0.75;    // clearance per side between cap and foot
pad = 1;            // rubber pad above and below the foot
clamp_play = 2;     // gap between cap and arm, so the screws clamp the foot
arm_screw_l = 40;   // M5 screws through the caps
pc_fit = 1.5;       // clearance around the PC

/* [Top bracket] */
clamp_h = 40;       // height of the clamp on the column
clamp_wall = 6;
clamp_gap = 2;      // gap between the two clamp halves, closed by the screws
col_fit = 0.5;      // clearance around the column
ledge_l = 30;       // how far the ledge reaches over the PC
ledge_t = 6;
felt = 2;           // felt pad between bracket and PC
strap_w = 25;
strap_t = 3;
screw_d = 5.5;
nut_af = 8.1;       // nut pockets across flats; M5 nuts are 8.0, so they press in and do not fall out
nut_h = 5;

$fn = 48;

// ---------------------------------------------------------------------------
// Derived positions
leg_in = -(foot_w / 2 + foot_fit);      // PC-side leg of the caps, inner face
leg_out = leg_in - cap_leg;             // outer face, towards the PC
pc_right = leg_out - pc_fit;
pc_left = pc_right - pc_w;
arm_left = pc_left - pc_fit - lip_t;
arm_top = foot_z - pad;                 // the PC's feet stand here
land_x = -foot_w / 2 + foot_rim;        // PC-side edge of the pad that fills the recess under the foot
arm_bottom = arm_top - arm_t;
pc_rear = col_y / 2 + foot_rear_at[1] - lip_t - pc_fit;
pc_front = pc_rear - pc_d;
pc_top = arm_top + pc_h;
lip_z = arm_top + pc_foot_h + lip_over;
clamp_z = pc_top + felt / 2 - clamp_h;
bracket_top = pc_top + felt / 2 + ledge_t;
slot_x = -(col_x / 2 + col_fit + clamp_wall + (strap_t + 2) / 2);
flange_l = 15;
flange_t = 10;
screw_y = col_y / 2 + col_fit + clamp_wall + flange_l / 2;
arm_screw_x = leg_out + cap_leg / 2 - 1;
col_top = foot_z + foot_t(true, 0) + col_fixed_h;

// The front parts are built like the rear ones in mirrored coordinates:
// v is the distance from the column centre, to the back or to the front.
function at(rear) = rear ? foot_rear_at : foot_front_at;
function th(rear) = rear ? foot_rear_t : foot_front_t;
function grip(rear) = [col_y / 2 + at(rear)[0], col_y / 2 + at(rear)[1]]; // clamp, from v to v
function v_end(rear) = (rear ? pc_rear : -pc_front) + pc_fit + lip_t;     // outer end of the arm
function v_caster(rear) = col_y / 2 + (rear ? foot_rear : foot_front) - caster_in;

// Foot thickness at distance d from the column face: straight line through the two given points.
function foot_t(rear, d) = th(rear)[0] + (th(rear)[1] - th(rear)[0]) * (d - at(rear)[0]) / (at(rear)[1] - at(rear)[0]);

function cap_top(rear) = foot_z + th(rear)[0] + pad + cap_t;
head_h = 5.5;
nut_pocket = 18;  // depth of the nut pockets in the arms
function screw_tip(rear) = cap_top(rear) - head_h - arm_screw_l;

echo(str("Velcro strap: ", strap_w, " mm wide, at least ", ceil((2 * (pc_w + pc_h) + 210) / 100) / 10, " m long"));
echo(str("PC: ", arm_top, " mm above the floor, arms ", arm_bottom, " mm above the floor"));
echo(str("Top of the bracket: ", bracket_top, " mm, fixed column ends at ", col_top, " mm"));

assert(bracket_top < col_top, "The top bracket would sit on the moving part of the column.");
assert(grip(true)[1] < v_caster(true) - caster_sweep, "The rear arm is in the way of the rear caster.");
assert(grip(false)[1] < v_caster(false) - caster_sweep, "The front arm is in the way of the front caster.");
assert(-pc_right - felt > -slot_x + strap_t / 2 + 4, "No room for the strap slot between column and PC.");
assert(arm_left + arm_len - land_x >= 30, "The pad below the foot is too short, make the arms longer or foot_rim smaller.");
for (r = [true, false]) {
    assert(screw_tip(r) > arm_bottom, "The arm screws stick out below the arm, use shorter ones.");
    assert(screw_tip(r) < arm_bottom + nut_pocket - nut_h - 1, "The arm screws do not reach through the nuts, use longer ones.");
}

// ---------------------------------------------------------------------------
module rrect(x0, y0, x1, y1, r) {
    translate([x0 + r, y0 + r]) offset(r) square([x1 - x0 - 2 * r, y1 - y0 - 2 * r]);
}

// Puts a part built in (x, v, z) behind or in front of the column.
module side(rear) { if (rear) children(); else mirror([0, 1, 0]) children(); }

// Screw positions of one clamp
module arm_screws(rear) {
    g = grip(rear);
    for (s = [-1, 1]) translate([arm_screw_x, (g[0] + g[1]) / 2 + s * 11, 0]) children();
}

// Arm outline seen from above
module arm_outline(rear) {
    v1 = v_end(rear);
    v0 = v1 - pc_feet_in - pc_fit - lip_t;
    g = grip(rear);
    tip = arm_left + arm_len;
    difference() {
        offset(-6) offset(6) union() {
            // deck under the PC
            rrect(arm_left, v0, leg_out, v1, 5);
            // brace from the deck to the clamp
            hull() {
                translate([leg_out - 70, v0 + 2]) square([1, 40]);
                translate([leg_out - 12, g[0]]) square([12, g[1] - g[0]]);
            }
            // tongue below the foot
            hull() {
                translate([leg_out - 12, g[0]]) square([12 - leg_out + leg_in, g[1] - g[0]]);
                rrect(tip - 12, g[0] + 9, tip, g[1] - 9, 5);
            }
        }
        // window under the middle of the PC, its feet stand at the corners
        rrect(pc_left + 62, v0 + 16, pc_right - 88, v1 - 18, 6);
        // swivel range of the caster
        translate([0, v_caster(rear)]) circle(caster_sweep + 1);
    }
}

// Arm in place
module arm(rear) {
    v1 = v_end(rear);
    g = grip(rear);
    side(rear) difference() {
        union() {
            translate([0, 0, arm_bottom]) linear_extrude(arm_t) arm_outline(rear);
            // pad that fills the recess in the underside of the foot, so the arm presses
            // on the flat middle and not only on the edge next to the PC; its PC-side
            // edge is chamfered, so the arm can be slid in under the foot
            intersection() {
                translate([0, 0, arm_top - 0.01]) linear_extrude(foot_recess + 0.01) offset(r = 2) offset(delta = -2)
                    intersection() {
                        arm_outline(rear);
                        translate([-foot_w / 2 + foot_rim - foot_recess, g[0]]) square([foot_w - 2 * foot_rim + foot_recess, g[1] - g[0]]);
                    }
                rotate([90, 0, 0]) linear_extrude(2000, center = true) polygon([
                    [land_x - foot_recess - 0.01, arm_top - 0.01], [land_x, arm_top + foot_recess],
                    [foot_w, arm_top + foot_recess], [foot_w, arm_top - 0.01]]);
            }
            translate([0, 0, arm_bottom]) linear_extrude(lip_z - arm_bottom) intersection() {
                arm_outline(rear);
                union() {
                    // edge on the glass side
                    translate([arm_left, v1 - 200]) square([lip_t, 200]);
                    // edge at the front or rear of the PC, in the corners only
                    translate([arm_left, v1 - lip_t]) square([corner_l, lip_t]);
                    translate([leg_out - corner_l, v1 - lip_t]) square([corner_l, lip_t]);
                }
            }
        }
        // lead-in chamfer on the inside of the edges
        translate([pc_left - pc_fit, 0, lip_z]) rotate([0, 45, 0]) cube([4, 1000, 4], center = true);
        translate([arm_left, v1 - lip_t, lip_z]) rotate([45, 0, 0]) cube([1000, 4, 4], center = true);
        arm_screws(rear) {
            translate([0, 0, arm_bottom - 1]) cylinder(d = screw_d, h = 100);
            translate([0, 0, arm_bottom - 1]) cylinder(d = nut_af / cos(30), h = nut_pocket + 1, $fn = 6);
        }
    }
}

// Cap in place: grips over the foot and below its wall-side edge. Hook it on there
// and swing it down; the screws on the PC side then pull cap and arm together.
module cap(rear) {
    g = grip(rear);
    w = g[1] - g[0];
    t = th(rear);
    top = cap_top(rear);
    xw = foot_w / 2 + foot_fit;
    side(rear) difference() {
        translate([0, g[1], 0]) rotate([90, 0, 0]) linear_extrude(w) difference() {
            union() {
                // PC-side leg, top and wall-side leg
                translate([0, arm_top + clamp_play]) rrect(leg_out, 0, xw + cap_t, top - arm_top - clamp_play, 3);
                // hook below the foot
                rrect(xw - cap_hook, foot_z - pad - hook_play - cap_t, xw + cap_t, top, 3);
            }
            translate([leg_in, foot_z - pad]) square([2 * xw - cap_hook, 4]);
            translate([leg_in, arm_top]) square([2 * xw - cap_hook - 0.01, clamp_play + 0.01]);
            // room above the hook
            translate([xw - cap_hook - 1, foot_z - pad - hook_play]) square([cap_hook + 1, hook_play + 0.01]);
        }
        // foot, with its slope
        translate([leg_in, 0, 0]) rotate([90, 0, 90]) linear_extrude(2 * xw) polygon([
            [g[0] - 1, foot_z - pad], [g[1] + 1, foot_z - pad],
            [g[1] + 1, foot_z + foot_t(rear, at(rear)[1] + 1) + pad], [g[0] - 1, foot_z + foot_t(rear, at(rear)[0] - 1) + pad]]);
        // taper inside the PC-side leg
        translate([0, g[1] + 1, 0]) rotate([90, 0, 0]) linear_extrude(w + 2) polygon([
            [leg_in + 0.01, arm_top], [leg_in - cap_relief, arm_top],
            [leg_in, foot_z + t[1]], [leg_in + 0.01, foot_z + t[1]]]);
        arm_screws(rear) {
            cylinder(d = screw_d, h = 200);
            translate([0, 0, top - head_h]) cylinder(d = 9.5, h = 20);
        }
    }
}

// Top bracket in place (PC side of the clamp).
module bracket() {
    xi = col_x / 2 + col_fit;
    yi = col_y / 2 + col_fit;
    yo = yi + clamp_wall;
    xpc = pc_right + felt;
    difference() {
        union() {
            translate([0, 0, clamp_z]) linear_extrude(bracket_top - clamp_z) {
                // block between column and PC, plus the two arms
                offset(-4) offset(4) union() {
                    rrect(xpc, -yo - flange_l, -xi, yo + flange_l, 4);
                    translate([-xi - 1, -yo]) square([xi + 1 - clamp_gap / 2, 2 * yo]);
                    translate([-clamp_gap / 2 - flange_t, -yo - flange_l]) square([flange_t, 2 * (yo + flange_l)]);
                }
            }
            // ledge over the top edge of the PC
            translate([0, 0, bracket_top - ledge_t]) linear_extrude(ledge_t)
                rrect(pc_right - ledge_l, -yo - flange_l, xpc + 10, yo + flange_l, 4);
        }
        // column
        translate([-xi, -yi, clamp_z - 1]) cube([2 * xi, 2 * yi, clamp_h + 100]);
        // strap slot, widened at both ends so the strap does not run over a sharp edge
        translate([slot_x, 0, 0]) {
            translate([0, 0, clamp_z - 1]) linear_extrude(200) strap_slot();
            translate([0, 0, bracket_top - 2]) linear_extrude(2.01, scale = [1.8, 1.1]) strap_slot();
            translate([0, 0, clamp_z + 2]) mirror([0, 0, 1]) linear_extrude(2.01, scale = [1.8, 1.1]) strap_slot();
        }
        clamp_screws();
    }
}

module strap_slot() {
    square([strap_t + 2, strap_w + 3], center = true);
}

// Screws run left to right; the nuts sit in pockets on the PC side.
module clamp_screws() {
    z = clamp_z + clamp_h / 2;
    for (s = [-1, 1]) translate([0, s * screw_y, z]) rotate([0, 90, 0]) {
        translate([0, 0, -col_x / 2 + 2]) cylinder(d = screw_d, h = 100);
        translate([0, 0, -clamp_gap / 2 - flange_t - 20]) cylinder(d = nut_af / cos(30), h = 20 + nut_h, $fn = 6);
    }
}

// Other half of the clamp, in place.
module counter_clamp() {
    xi = col_x / 2 + col_fit;
    yi = col_y / 2 + col_fit;
    yo = yi + clamp_wall;
    difference() {
        translate([0, 0, clamp_z]) linear_extrude(clamp_h) difference() {
            offset(-4) offset(4) union() {
                rrect(clamp_gap / 2, -yo, xi + clamp_wall, yo, 4);
                translate([clamp_gap / 2, -yo - flange_l]) square([flange_t, 2 * (yo + flange_l)]);
            }
            translate([-xi, -yi]) square([2 * xi, 2 * yi]);
        }
        clamp_screws();
    }
}

// ---------------------------------------------------------------------------
// Ghosts
module desk_leg() {
    z = foot_z + foot_t(true, 0);
    translate([-col_x / 2, -col_y / 2, foot_z]) cube([col_x, col_y, z - foot_z + col_fixed_h]);
    translate([-32.5, -32.5, z]) cube([65, 65, col_fixed_h + 120]); // moving tube, 65 mm
    for (r = [true, false]) side(r) difference() {
        hull() for (d = [0, r ? foot_rear : foot_front])
            translate([-foot_w / 2, col_y / 2 + d - 1, foot_z]) cube([foot_w, 1, foot_t(r, d)]);
        // recess in the underside, here with 3 mm edges
        translate([-foot_w / 2 + 3, col_y / 2 + 1, foot_z - 1]) cube([foot_w - 6, (r ? foot_rear : foot_front) - 2, foot_recess + 1]);
    }
}

module casters() {
    for (r = [true, false]) side(r) translate([0, v_caster(r) + 22, 29]) {
        rotate([0, 90, 0]) cylinder(d = 58, h = 52, center = true);
        translate([0, -22, 0]) cylinder(d = 11, h = foot_z - 29);
    }
}

// Space the casters need when they turn
module caster_space() {
    for (r = [true, false]) side(r) translate([0, v_caster(r), 0]) cylinder(r = caster_sweep, h = foot_z - 4);
}

module pc() {
    translate([pc_left, pc_front, arm_top + pc_foot_h]) cube([pc_w, pc_d, pc_h - pc_foot_h]);
    for (x = [pc_left + 10, pc_right - 40]) for (y = [pc_front + 15, pc_rear - 55])
        translate([x, y, arm_top]) cube([30, 40, pc_foot_h]);
}

// Velcro loop: up through the bracket, over the PC, down the glass side and back below the PC.
module strap() {
    t = 2;
    zb = arm_top + pc_foot_h - t;
    xr = -foot_w / 2 - 3;
    pts = [[slot_x, zb + 45], [slot_x, bracket_top + 1], [pc_right - ledge_l - 2, bracket_top + 1],
           [pc_right - ledge_l - 12, pc_top + 1], [pc_left - 1, pc_top + 1], [pc_left - 1, zb],
           [pc_right, zb], [xr - 1, zb + 12], [slot_x - 1.5, zb + 45], [slot_x, zb + 60]];
    for (i = [0 : len(pts) - 2]) hull() for (p = [pts[i], pts[i + 1]])
        translate([p[0], 0, p[1]]) cube([t, strap_w, t], center = true);
}

// Rubber pad on the raised pad of the arm, below the foot
module arm_rubber(rear) {
    g = grip(rear);
    side(rear) translate([0, 0, arm_top + foot_recess]) linear_extrude(pad) offset(delta = -1.5) intersection() {
        arm_outline(rear);
        translate([land_x, g[0]]) square([foot_w, g[1] - g[0]]);
    }
}

// Rubber pad inside the cap, on top of the foot
module cap_rubber(rear) {
    g = grip(rear);
    t0 = foot_z + foot_t(rear, at(rear)[0] + 1);
    t1 = foot_z + foot_t(rear, at(rear)[1] - 1);
    side(rear) translate([-foot_w / 2 + 1, 0, 0]) rotate([90, 0, 90]) linear_extrude(foot_w - 2) polygon([
        [g[0] + 1, t0], [g[1] - 1, t1], [g[1] - 1, t1 + pad], [g[0] + 1, t0 + pad]]);
}

// Felt on the bracket: below the ledge and on the side facing the PC
module bracket_felt() {
    y = col_y / 2 + col_fit + clamp_wall + flange_l - 2;
    translate([pc_right - ledge_l + 2, -y, pc_top - felt / 2]) cube([ledge_l - 2 + felt, 2 * y, felt]);
    translate([pc_right, -y, clamp_z + 2]) cube([felt, 2 * y, pc_top - felt / 2 - clamp_z - 2]);
}

module assembly() {
    color("orange") { arm(true); arm(false); bracket(); }
    color("gold") { cap(true); cap(false); counter_clamp(); }
    color("teal") for (r = [true, false]) { arm_rubber(r); cap_rubber(r); }
    color("purple") bracket_felt();
    if (show_ghosts) {
        color("red") strap();
        color("dimgray") desk_leg();
        color("black") casters();
        %pc();
    }
}

// ---------------------------------------------------------------------------
// Print orientation: arms as used, caps on their side, bracket upside down.
module print_arm(rear) { translate([-arm_left, rear ? -v_end(rear) : v_end(rear), -arm_bottom]) arm(rear); }
module print_cap(rear) { translate([-leg_out, 0, grip(rear)[1]]) rotate([rear ? -90 : 90, 0, 0]) translate([0, 0, -foot_z]) cap(rear); }
module print_bracket() { translate([-pc_right + ledge_l, 0, bracket_top]) rotate([180, 0, 0]) bracket(); }
module print_counter() { translate([0, 0, -clamp_z]) counter_clamp(); }

// Test piece for the nut pockets: pockets 0.1 mm smaller than nut_af, nut_af and 0.1 mm larger,
// marked with 1, 2 and 3 notches. Print it like the arms (pockets on the bed) and pick the one that holds.
module nut_test() {
    sizes = [nut_af - 0.1, nut_af, nut_af + 0.1];
    difference() {
        cube([16 * len(sizes) + 6, 20, 10]);
        for (i = [0 : len(sizes) - 1]) translate([11 + 16 * i, 10, 0]) {
            translate([0, 0, -1]) cylinder(d = screw_d, h = 12);
            translate([0, 0, -1]) cylinder(d = sizes[i] / cos(30), h = nut_h + 2, $fn = 6);
            for (k = [0 : i]) translate([(k - i / 2) * 3 - 0.75, 8.5, 9]) cube([1.5, 2, 2]);
        }
    }
    echo(str("Nut test pockets: ", sizes, " mm across flats, marked with 1, 2, 3 notches"));
}

module print_layout() {
    translate([0, 70, 0]) print_arm(true);
    translate([0, 80, 0]) print_arm(false);
    translate([0, 185, 0]) print_cap(true);
    translate([120, 230, 0]) print_cap(false);
    translate([300, 60, 0]) print_bracket();
    translate([410, 60, 0]) print_counter();
}

if (view == "assembly") assembly();
else if (view == "arm_rear") print_arm(true);
else if (view == "arm_front") print_arm(false);
else if (view == "cap_rear") print_cap(true);
else if (view == "cap_front") print_cap(false);
else if (view == "bracket") print_bracket();
else if (view == "counter_clamp") print_counter();
else if (view == "nut_test") nut_test();
else print_layout();
