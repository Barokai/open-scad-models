// Subwoofer hanger under the desktop of a FlexiSpot E7 Flow, at the left leg
//
// Holds the subwoofer of a Logitech Z533 (H 265 x W 255 x D 195 mm, 4 kg) behind
// the left column, below the rear of the desktop. It hangs from the sloped L bracket
// that continues the leg's top rail towards the back of the desk and is screwed to
// the underside of the desktop. So it rises and lowers with the desktop and nothing
// is drilled.
//
// One printed hanger is clamped to the vertical side (web) of the L bracket, at the
// middle of the subwoofer. The web sits between a fixed jaw on the hanger and a loose
// jaw, both lined with rubber, and two M5 bolts below the web's lower edge pull the
// jaws together. A ledge at the foot of the fixed jaw keeps the jaws parallel. The
// subwoofer's top rests against the hanger's deck through felt, which keeps it from
// tipping forwards or backwards. Two Velcro straps hold it: each hooks round the bar
// at one end of the deck, and they meet in two rings on the subwoofer's fabric front.
// No strap can run over the deck, because the bracket and the jaws stand on it.
//
// The L bracket's flat strip points inwards (+X, towards the middle of the desk) and
// its web is the outer edge. The fixed jaw sits on the outside of the web, the loose
// jaw under the flat strip. A short Velcro strap runs through a tunnel on the deck,
// round the bracket and between its flat strip and the desktop. It hangs slack and
// only catches the subwoofer if the clamp ever slips. (The hanger was first planned
// for the right leg, where the flat strip points the other way; that is why the
// tunnel sits on the outside of the web and the safety strap runs across.)
//
// Parts: hanger (deck with the fixed jaw), loose jaw. Second version of the loose jaw
// (jaw_hook): the same jaw with a hook that reaches up the inside of the web, along the
// underside of the flat strip, round its free edge and back over its top, into the gap
// between the strip and the desktop. It holds even if the bolts loosen. hook_test is a
// 10 mm slice of its top for a fit test.
// Hardware: 2 x M5x25 bolts, 2 x M5 nuts, 2 washers, two Velcro straps up to 38 mm
// wide and two rings (the lengths are echoed when rendering), a short Velcro strap for the safety loop
// (20 mm wide, at most 2 mm thick, about 30 cm), 1 mm solid rubber, 2 mm felt.
//
// Coordinates (mm): origin on the floor below the centre of the left column, X to the
// right, Y to the back, Z up. The subwoofer's fabric front faces left (-X, the left
// edge of the desk), its jacks face right (+X, the middle of the desk) and its driver
// on the side faces the front (-Y, towards the column).
//
// Values marked PLACEHOLDER are estimated from photos. Check them first.

/* [View] */
view = "print"; // [print, assembly, hanger, jaw, jaw_hook, hook_test]
// Loose jaw in the assembly view: plain (as mounted) or with a hook over the bracket's flat strip
jaw_style = "plain"; // [plain, hook]
// Desktop surface above the floor in the assembly view: 710 sitting, 1080 standing
desk_top = 710;
// Show desk leg, desktop, rail, subwoofer and straps in the assembly view
show_ghosts = true;

/* [Desk] */
col_back = 35;          // back face of the column behind its centre (70 x 70 mm column)
desk_t = 25;            // PLACEHOLDER: desktop thickness
desk_back = col_back + 285;  // rear edge of the desktop (measured from the column's back face)
desk_left = 150;        // PLACEHOLDER: left edge of the desktop from the column centre (assembly view only)
rail_w = 60;            // PLACEHOLDER: width of the leg's top rail (assembly view only)
rail_h = 50;            // PLACEHOLDER: how far the rail reaches below the desktop (assembly view only)
rail_front = -440;      // PLACEHOLDER: front end of the rail (assembly view only)

/* [L bracket behind the rail] */
wing_tip = col_back + 175;   // rear end of the bracket (measured from the column's back face)
wing_l = 165;           // length of the bracket, from the end of the rail to its tip
wing_t = 3;             // sheet thickness
wing_ref = 90;          // the web's depth below the desktop was measured this far behind the end of the rail ...
wing_ref_d = 40;        // ... and is this deep there
wing_slope = 0.15;      // PLACEHOLDER: how much the web's lower edge rises per mm towards the tip
web_x = 0;              // PLACEHOLDER: the web (the outer edge of the L), left/right of the column centre
flange_w = 32;          // width of the flat strip under the desktop; it points inwards (+X) from the web
                        // (measured about 30; the second fit test of the hook jaw needed 2 mm more)

/* [Subwoofer] */
sub_w = 255;            // width from side to side (driver on one side), here front to back along the desk
sub_d = 195;            // depth from the fabric front to the jacks, here left to right
sub_h = 265;
sub_x0 = -50;           // fabric front of the subwoofer
sub_y0 = 62;            // front end of the subwoofer behind the column centre

/* [Hanger] */
clamp_y = [120, 175];   // the jaws grip the web between these distances behind the column centre
deck_y = [120, 264];    // deck on top of the subwoofer, front to back
deck_t = 8;
jaw_t = 10;             // thickness of each jaw
jaw_clear = 7;          // the jaws end this far below the desktop, clear of the bracket's flat strip
rubber = 1;
squeeze = 0.6;          // how much the rubber is pressed together when the ledge stops the loose jaw
felt = 2;
bar_w = 8;              // bar the strap wraps around
strap_w = 38;
strap_t = 3;
// Safety loop: a short Velcro strap through a tunnel on the deck, up both sides of the
// L bracket and between its flat strip and the desktop. It holds the subwoofer if the
// clamp ever slips.
safety_w = 20;          // width of the safety strap
safety_t = 2;           // its thickness; it has to fit between the bracket and the desktop
// Hook jaw (second version of the loose jaw)
strip_gap = 3.5;        // gap between the bracket's flat strip and the desktop (fit test: the lip
                        // for 2.5 had 1 mm more room above it)
lip_l = 20;             // the hook reaches this far back over the top of the strip, from its free edge
hook_t = 4;             // thickness of the hook round the strip's edge
arm_t = 4;              // thickness of the hook below the strip
hook_c = 0.4;           // clearance above and below the strip
hook_cx = 1;            // clearance at the strip's free edge
arm_up = 1;             // the part below the strip sits this much higher than hook_c alone gives
                        // (fit test 2: 1 mm of room below the strip)
                        // Fit test 3 with these values fits, with room for the rubber on the face.
bolt_d = 5.5;
bolt_l = 25;
nut_af = 8.3;
nut_h = 5;
bolt_in = 8;            // bolt centres from the ends of the jaws

ring_up = 1 / 3;        // the rings sit this far up the fabric front (assembly view only)
fixed_top = 615;        // fixed part of the column ends here (as in flexispot-pc-holder.scad)

$fn = 48;

// ---------------------------------------------------------------------------
// Derived positions
desk_under = desk_top - desk_t;
rail_bot = desk_under - rail_h;
wing_root = wing_tip - wing_l;                      // end of the rail
function web_depth(y) = wing_ref_d - wing_slope * (y - wing_root - wing_ref);

sub_x1 = sub_x0 + sub_d;
sub_y1 = sub_y0 + sub_w;
strap_y = sub_y0 + sub_w / 2;                       // strap round the middle of the subwoofer

gap = wing_t + 2 * rubber;                          // between the jaws
fj_x1 = web_x - wing_t / 2 - rubber;                // fixed jaw, face towards the web
fj_x0 = fj_x1 - jaw_t;
lj_x0 = web_x + wing_t / 2 + rubber;                // loose jaw, face towards the web
lj_x1 = lj_x0 + jaw_t;
clamp_l = clamp_y[1] - clamp_y[0];

// Hook jaw (heights below the desktop underside)
strip_bot_dn = strip_gap + wing_t;                  // underside of the flat strip
arm_top_dn = strip_bot_dn + hook_c - arm_up;        // top of the hook jaw's part below the strip
edge_x = web_x - wing_t / 2 + flange_w;             // free edge of the flat strip
post_x0 = edge_x + hook_cx;
post_x1 = post_x0 + hook_t;
lip_th = strip_gap - 2 * hook_c;

// Heights below the desktop underside (positive = further down)
edge_max = web_depth(clamp_y[0]);                   // deepest point of the web within the jaws
bolt_dn = edge_max + 1 + bolt_d / 2;                // bolt centres, just below the web
ledge_dn = bolt_dn + bolt_d / 2 + 1;                // top of the ledge
deck_top_dn = ledge_dn + 5;
deck_bot_dn = deck_top_dn + deck_t;
sub_top_dn = deck_bot_dn + felt;
jaw_h = deck_top_dn - jaw_clear;

slot_l = [sub_x0 - strap_t - 2, sub_x0];            // strap slots, left and right
slot_r = [sub_x1, sub_x1 + strap_t + 2];
arm_x0 = slot_l[0] - bar_w;
arm_x1 = slot_r[1] + bar_w;
safety_y = clamp_y[1] + 3 + 2 + safety_w / 2;     // centre of the safety strap, just behind the jaws
tun_x = [web_x - 30, web_x + wing_t / 2];           // tunnel for the safety strap, on the outside of the web
tun_wall = 3;
tun_roof = 4;
tun_h = deck_t + safety_t + 1.5 + tun_roof;         // tunnel top above the deck's underside
safety_len = 2 * (deck_top_dn + safety_t) + 2 * (flange_w + wing_t + safety_t) + 100;
bar_y = [strap_y - strap_w / 2 - 1.5 - bar_w, strap_y + strap_w / 2 + 1.5 + bar_w];

// Straps: each hooks round one bar, with 100 mm stuck back onto itself. The back strap runs
// down the jack side, under the subwoofer and up the fabric front to the rings (60 mm for
// fixing them); the front strap runs down the fabric front, through the rings and 150 mm back up.
hook = 2 * (bar_w + deck_t) + 100;
drop = deck_t + felt + sub_h + strap_t;
ring_z = sub_h * ring_up;                           // rings above the subwoofer's bottom
back_len = hook + drop + sub_d + 2 * strap_t + ring_z + 60;
front_len = hook + drop - ring_z + 150;

echo(str("Straps: ", strap_w, " mm wide at most, about ", ceil(back_len / 50) * 5, " cm (back, with the rings) and ", ceil(front_len / 50) * 5, " cm (front)"));
echo(str("Subwoofer: ", desk_under - sub_top_dn - sub_h, " to ", desk_under - sub_top_dn, " mm above the floor at a desktop height of ", desk_top, " mm"));
echo(str("Web depth at the jaws: ", web_depth(clamp_y[0]), " mm at the front, ", web_depth(clamp_y[1]), " mm at the rear; the jaws grip ", web_depth(clamp_y[0]) - jaw_clear, " to ", web_depth(clamp_y[1]) - jaw_clear, " mm of it"));
echo(str("Hook jaw: lip ", lip_th, " mm thick, ", lip_l, " mm over the strip; part ", post_x1 - lj_x0, " x ", clamp_l, " mm"));
echo(str("Safety strap: ", safety_w, " mm wide, at most ", safety_t, " mm thick, about ", ceil(safety_len / 50) * 5, " cm long"));

assert(sub_y0 >= col_back + 10, "The subwoofer hits the column; move it back (sub_y0).");
assert(sub_y1 <= desk_back, "The subwoofer sticks out behind the desktop; move it forward (sub_y0).");
assert(clamp_y[0] >= wing_root + 10 && clamp_y[1] <= wing_tip - 15, "The jaws are not on the L bracket; check clamp_y.");
assert(web_depth(clamp_y[1]) - jaw_clear >= 15, "The web is too shallow at the rear of the jaws; move clamp_y forward.");
assert(clamp_y[0] >= deck_y[0] && clamp_y[1] <= deck_y[1], "The jaws must sit on the deck; check clamp_y and deck_y.");
assert(bar_y[0] >= deck_y[0] && bar_y[1] <= deck_y[1], "The strap bar must lie within the deck; check deck_y.");
assert(fj_x0 - 3 >= sub_x0 && lj_x1 <= sub_x1, "The jaws do not fit on the deck; check web_x.");
assert(safety_y + safety_w / 2 + 3 <= wing_tip - 5, "The safety strap is too close to the tip of the L bracket; move clamp_y forward.");
assert(safety_y + safety_w / 2 + tun_wall + 1 <= deck_y[1], "The safety tunnel must lie within the deck; check deck_y.");
assert(tun_x[0] - 1 >= sub_x0 && tun_x[1] + 1 <= sub_x1, "The safety tunnel does not fit on the deck; check web_x.");
assert(lip_th >= 1.5, "The gap above the flat strip is too small for the hook's lip (strip_gap).");
assert(edge_x - lip_l >= web_x + wing_t / 2 + 4, "The hook's lip reaches the bend of the L bracket; shorten lip_l.");
assert(safety_y - safety_w / 2 >= clamp_y[1] + 2, "The safety strap runs where the hook's lip lies.");
assert(bolt_l >= 2 * jaw_t + gap && bolt_l <= 2 * jaw_t + gap + 4, "The bolt length does not fit the jaws (bolt_l).");

// ---------------------------------------------------------------------------
module rrect(x0, y0, x1, y1, r) {
    translate([x0 + r, y0 + r]) offset(r) square([x1 - x0 - 2 * r, y1 - y0 - 2 * r]);
}

// Deck outline: the plate on the subwoofer's top and the bar for the strap
module deck_2d() {
    difference() {
        offset(-6) offset(6) union() {
            rrect(sub_x0, deck_y[0], sub_x1, deck_y[1], 4);
            rrect(arm_x0, bar_y[0], arm_x1, bar_y[1], 4);
        }
        for (s = [slot_l, slot_r])
            translate([s[0], strap_y - strap_w / 2 - 1.5]) square([s[1] - s[0], strap_w + 3]);
    }
}

// Hanger in local coordinates: z = 0 at the deck's underside, x and y as in the assembly
module hanger_local() {
    zt = deck_t;                                    // deck top
    zb = deck_bot_dn - bolt_dn;                     // bolt centres above the deck's underside
    difference() {
        union() {
            linear_extrude(deck_t) deck_2d();
            // fixed jaw
            translate([fj_x0, clamp_y[0], 0]) cube([jaw_t, clamp_l, deck_t + jaw_h]);
            // ledge that stops the loose jaw
            translate([fj_x1 - 0.01, clamp_y[0], 0]) cube([gap - squeeze + 0.01, clamp_l, deck_bot_dn - ledge_dn]);
            // tunnel for the safety strap
            translate([tun_x[0], safety_y - safety_w / 2 - 1 - tun_wall, 0]) difference() {
                cube([tun_x[1] - tun_x[0], safety_w + 2 + 2 * tun_wall, tun_h]);
                translate([-1, tun_wall, deck_t]) cube([tun_x[1] - tun_x[0] + 2, safety_w + 2, safety_t + 1.5]);
            }
            // gussets on the outside of the fixed jaw, at its ends, clear of the bolt heads
            for (y = [clamp_y[0], clamp_y[1] - 3])
                translate([fj_x0 + 0.01, y, deck_t - 0.01]) rotate([90, 0, 0]) mirror([0, 0, 1])
                    linear_extrude(3) polygon([[0, 0], [-15, 0], [0, 20]]);
        }
        // bolts, heads on the left
        for (y = [clamp_y[0] + bolt_in, clamp_y[1] - bolt_in])
            translate([fj_x0 - 10, y, zb]) rotate([0, 90, 0]) cylinder(d = bolt_d, h = jaw_t + 20);
        // lead-in for the web at the top of the jaw
        translate([fj_x1, clamp_y[0] - 1, deck_t + jaw_h]) rotate([-90, 0, 0])
            linear_extrude(clamp_l + 2) polygon([[0.01, 0.01], [-2, 0.01], [0.01, 2]]);
    }
}

// Loose jaw in local coordinates as the hanger
module jaw_local() {
    zb = deck_bot_dn - bolt_dn;
    difference() {
        translate([lj_x0, clamp_y[0], deck_t + 0.5]) cube([jaw_t, clamp_l, jaw_h - 0.5]);
        for (y = [clamp_y[0] + bolt_in, clamp_y[1] - bolt_in]) {
            translate([lj_x0 - 1, y, zb]) rotate([0, 90, 0]) cylinder(d = bolt_d, h = jaw_t + 2);
            // nut pocket on the outside
            translate([lj_x1 - nut_h, y, zb]) rotate([0, 90, 0]) rotate([0, 0, 30]) cylinder(d = nut_af / cos(30), h = nut_h + 1, $fn = 6);
        }
        translate([lj_x0, clamp_y[0] - 1, deck_t + jaw_h]) rotate([-90, 0, 0])
            linear_extrude(clamp_l + 2) polygon([[-0.01, 0.01], [2, 0.01], [-0.01, 2]]);
    }
}

// Hook jaw in local coordinates as the hanger: the loose jaw with a hook over the flat strip.
function zloc(dn) = deck_bot_dn - dn;               // local height of a point dn below the desktop
module jaw_hook_local() {
    top = zloc(arm_top_dn);
    arm0 = top - arm_t;
    zb = deck_bot_dn - bolt_dn;
    difference() {
        translate([0, clamp_y[1], 0]) rotate([90, 0, 0]) linear_extrude(clamp_l) union() {
            translate([lj_x0, deck_t + 0.5]) square([jaw_t, top - deck_t - 0.5]);   // jaw
            translate([lj_x0, arm0]) square([post_x1 - lj_x0, arm_t]);               // below the strip
            translate([post_x0, arm0]) square([hook_t, zloc(hook_c) - arm0]);         // round the edge
            translate([edge_x - lip_l, zloc(strip_gap - hook_c)]) square([post_x1 - edge_x + lip_l, lip_th]); // over the strip
        }
        for (y = [clamp_y[0] + bolt_in, clamp_y[1] - bolt_in]) {
            translate([lj_x0 - 1, y, zb]) rotate([0, 90, 0]) cylinder(d = bolt_d, h = jaw_t + 2);
            translate([lj_x1 - nut_h, y, zb]) rotate([0, 90, 0]) rotate([0, 0, 30]) cylinder(d = nut_af / cos(30), h = nut_h + 1, $fn = 6);
        }
        // chamfer for the bend of the L bracket (the triangle reaches past the corner, so no skin is left)
        translate([lj_x0, clamp_y[0] - 1, top]) rotate([-90, 0, 0])
            linear_extrude(clamp_l + 2) polygon([[-1, -1], [5, -1], [-1, 5]]);
    }
}

module place() { translate([0, 0, desk_under - deck_bot_dn]) children(); }

// ---------------------------------------------------------------------------
// Ghosts
module subwoofer() {
    z0 = desk_under - sub_top_dn - sub_h;
    translate([sub_x0, sub_y0, z0]) {
        color("#2b2b2b") cube([sub_d, sub_w, sub_h]);
        // fabric front on the left (-X)
        color("#3c3c3c") translate([-0.8, 4, 4]) cube([1, sub_w - 8, sub_h - 8]);
        // driver on the side towards the front (-Y, the column), golden ring
        translate([sub_d / 2, 0, sub_h / 2]) rotate([90, 0, 0]) {
            color("#c9a227") difference() { cylinder(d = 175, h = 1.5, $fn = 64); translate([0, 0, -1]) cylinder(d = 150, h = 4, $fn = 64); }
            color("#555") cylinder(d = 133, h = 0.8, $fn = 64);
        }
        // jack panel on the back (+X), near the rear end; the plugs need about 50 mm
        color("#888") translate([sub_d, sub_w - 80, sub_h * 0.25]) cube([1, 60, 130]);
    }
}

module desk() {
    %translate([-desk_left, desk_back - 800, desk_under]) cube([1000, 800, desk_t]);
    color("#1d1d1d") {
        // top rail of the leg
        translate([-rail_w / 2, rail_front, rail_bot]) cube([rail_w, wing_root - rail_front, rail_h]);
        // L bracket: flat strip against the desktop (inwards, +X) and the sloped web
        translate([web_x - wing_t / 2, wing_root, desk_under - strip_gap - wing_t]) cube([flange_w, wing_l, wing_t]);
        translate([web_x - wing_t / 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(wing_t)
            polygon([[wing_root, desk_under - strip_gap], [wing_tip, desk_under - strip_gap],
                     [wing_tip, desk_under - web_depth(wing_tip)], [wing_root, desk_under - web_depth(wing_root)]]);
    }
    // moving part of the column up to the rail
    color("dimgray") translate([-32.5, -32.5, fixed_top - 15]) cube([65, 65, rail_bot - fixed_top + 15]);
}

module band(pts, t, w, y) {
    for (i = [0 : len(pts) - 2]) hull() for (p = [pts[i], pts[i + 1]])
        translate([p[0], y, p[1]]) cube([t, w, t], center = true);
}

// Straps, each hooked round the bar at one end of the deck. The back strap runs down the
// jack side, under the subwoofer and up the fabric front to the rings; the front strap
// runs down the fabric front, through the rings and back up.
module back_strap() {
    t = strap_t;
    zt = desk_under - deck_top_dn;
    zb = desk_under - sub_top_dn - sub_h - t;
    zr = desk_under - sub_top_dn - sub_h + ring_z;
    band([[slot_r[1] + t / 2 + 0.5, zt - 100], [arm_x1 + 1, zt - 10], [arm_x1 + 1, zt + 1], [slot_r[0] + t / 2 + 0.5, zt + 1],
          [sub_x1 + t / 2, zb], [sub_x0 - t / 2, zb], [sub_x0 - t / 2, zr - 4]], t, strap_w, strap_y);
}

module front_strap() {
    t = strap_t;
    zt = desk_under - deck_top_dn;
    zr = desk_under - sub_top_dn - sub_h + ring_z;
    band([[slot_l[0] - t / 2 - 0.5, zt - 100], [arm_x0 - 1, zt - 10], [arm_x0 - 1, zt + 1], [slot_l[1] - t / 2 - 0.5, zt + 1],
          [sub_x0 - t / 2, zr - 10], [sub_x0 - 3 * t, zr - 10], [sub_x0 - 3 * t, zr + 150]], t, strap_w, strap_y);
}

module rings() {
    zr = desk_under - sub_top_dn - sub_h + ring_z;
    for (dz = [-8, 0]) translate([sub_x0 - 2 * strap_t, strap_y, zr + dz]) difference() {
        cube([12, strap_w + 8, 3], center = true);
        cube([8, strap_w + 2, 4], center = true);
    }
}

// Safety loop: from the tunnel up the outside of the web, between the flat strip and the
// desktop to its inner edge, down to the deck and back across it to the tunnel.
module safety_strap() {
    t = safety_t;
    zt = desk_under - t / 2 - 0.3;                  // in the gap between the bracket and the desktop
    zb = desk_under - deck_top_dn + t / 2 + 0.5;
    xo = web_x - wing_t / 2 - t / 2 - 6;            // up the outside of the web
    xi = web_x - wing_t / 2 + flange_w + t / 2;     // down the inner edge of the flat strip
    band([[tun_x[0] + 5, zb], [xo, zb], [xo, zt], [xi, zt], [xi, zb], [tun_x[1], zb]], t, safety_w, safety_y);
}

module bolts() {
    z = desk_under - bolt_dn;
    for (y = [clamp_y[0] + bolt_in, clamp_y[1] - bolt_in])
        translate([fj_x0 - 4, y, z]) rotate([0, 90, 0]) {
            cylinder(d = 8.5, h = 4);
            cylinder(d = 5, h = bolt_l + 4);
        }
}

module hanger_assembly() {
    place() {
        color("orange") hanger_local();
        color("darkorange") if (jaw_style == "hook") jaw_hook_local(); else jaw_local();
    }
    color("silver") bolts();
    // felt under the deck, rubber on the jaws
    color("purple") translate([sub_x0 + 1, deck_y[0] + 1, desk_under - sub_top_dn]) cube([sub_d - 2, deck_y[1] - deck_y[0] - 2, felt]);
    color("teal") for (x = [fj_x1, web_x + wing_t / 2])
        translate([x, clamp_y[0] + 2, desk_under - jaw_clear - (jaw_h - 6)]) cube([rubber, clamp_l - 4, jaw_h - 7]);
    if (show_ghosts) {
        color("red") front_strap();
        color("#7a3fc4") back_strap();
        color("silver") rings();
        color("crimson") safety_strap();
        subwoofer();
        desk();
        // left desk leg (the mirror image of the right one) with its casters
        mirror([1, 0, 0]) {
            difference() {
                color("dimgray") desk_leg();
                translate([-40, -40, rail_bot]) cube([80, 80, 300]);
            }
            color("black") casters();
        }
    }
}

use <flexispot-pc-holder.scad>  // desk_leg() and casters() for the ghosts

// ---------------------------------------------------------------------------
// Print orientation: hanger flat on its deck, loose jaw on its face towards the web.
module print_hanger() { translate([-arm_x0, -deck_y[0], 0]) hanger_local(); }
module print_jaw() { translate([deck_t + jaw_h, -clamp_y[0], -lj_x0]) rotate([0, -90, 0]) jaw_local(); }

// Hook jaw standing on its rear end: the hook's profile lies flat, so its layers run along the lip.
module print_jaw_hook() { translate([-lj_x0, -deck_t - 0.5, clamp_y[1]]) rotate([-90, 0, 0]) jaw_hook_local(); }

// Fit test: a 10 mm slice of the hook jaw's top, between the bolts, printed like the jaw
module hook_test() {
    z0 = zloc(arm_top_dn) - arm_t - 10;
    y0 = clamp_y[0] + 20;
    translate([-lj_x0, -z0, y0 + 10]) rotate([-90, 0, 0]) intersection() {
        jaw_hook_local();
        translate([lj_x0 - 1, y0, z0]) cube([post_x1 - lj_x0 + 2, 10, 100]);
    }
}

module print_layout() {
    print_hanger();
    // loose jaw beside the deck, standing on its face towards the web
    translate([arm_x1 - arm_x0 - jaw_h, deck_y[1] - deck_y[0] + 8, 0]) print_jaw();
}

if (view == "assembly") hanger_assembly();
else if (view == "hanger") print_hanger();
else if (view == "jaw") print_jaw();
else if (view == "jaw_hook") print_jaw_hook();
else if (view == "hook_test") hook_test();
else print_layout();
