// Cellar climate monitor, outdoor radiation shield (Stevenson-screen style)
// Holds the outdoor DHT20-I2C module of the ESPHome device "cellar-climate-monitor", and optionally
// FPC-4P adapter 2 (fpc_inside). Print in WHITE PETG or ASA (PLA softens in the sun).
//
// Parts, bottom to top (held together by three printed pins, or by M3 rods / long M3 screws):
//   - stand: flat ring with three columns. It lifts the shield so the cable can come in from
//     below after a downward drip loop. Stand it on the sill, or tape the ring down.
//   - base:  plate with vent holes and a mast. The DHT20-I2C sits on the back of the mast, header end
//     down, sensor facing outwards.
//     fpc_inside = false (default): FPC-4P adapter 2 stays outside, somewhere dry. Its four Dupont
//     wires come up through a hole in the plate to the DHT20.
//     fpc_inside = true: FPC-4P adapter 2 sits on the front of the mast with its FFC connector at the
//     bottom, right above a slot for the flat cable.
//   - pins:  rod_type = "pin": three printed pins with a head on the roof, and a printed hex nut
//     pressed onto each pin's end in the stand's nut pocket.
//   - ring_n louvre rings: sloped shells (open between the rings for air, closed to rain falling
//     at the usual angles). Identical parts, print ring_n of them.
//   - roof:  solid top with a wider sloped skirt.
//
// Coordinates (assembled): Z = up, the shield's axis at x = y = 0. The FPC-4P (if inside) faces +X,
// the DHT20 faces -X. The base plate's underside lies at z = 0 (the stand is below it).
//
// Print orientation (the "print" view lays the parts out like this), no supports needed:
//   stand, base and rings upright as assembled; the roof upside down on its flat top;
//   the pins lying flat (they have a flat underside), the hex nuts upright.
//   The board standoffs and screw holes on the mast are teardrop-shaped, so they print on a vertical face.
//
// Values marked PLACEHOLDER were estimated from photos. Check them against the real boards.

$fn = 64;

// --- View ---
view    = "print";  // "print" = stand, base, one ring, the roof and the pins side by side,
                    // "stand" / "base" / "ring" / "roof" / "pins" = one part (print orientation),
                    // "assembly" = preview with boards, "section" = assembly cut open along the X axis
explode = 0;        // extra gap between the parts in the assembly view

// --- Jumper wires (female-female Dupont) ---
header_spacer_h  = 2.5;
dupont_housing_l = 14;
dupont_w         = 2.54;
wire_bend        = 6;

// --- AZ "DHT20-I2C" module (same values as the indoor box) ---
dht_l             = 28;    // measured
dht_w             = 13;    // measured
dht_t             = 1.6;
dht_hole_d        = 3.0;   // PLACEHOLDER
dht_hole_from_hdr = 6.0;   // PLACEHOLDER: hole centre from the header-end edge
dht_hdr_reach     = 1.0;   // PLACEHOLDER: plugged Dupont housings start this far past the PCB edge
dht_body          = [12, 15, 4];  // PLACEHOLDER: sensor body [across, along, height], at the far end
dht_body_gap      = 0.5;

// --- "FPC-4P 0.5MM" adapter board (same values as the indoor box) ---
fpc_inside        = false; // false: the FPC-4P stays outside, its Dupont wires come in through wire_hole_d
wire_hole_d       = 6;     // hole in the base plate for the four Dupont wires (a housing passes it)
fpc_l             = 24;    // measured
fpc_w             = 15;    // measured
fpc_t             = 1.6;
fpc_hole_d        = 2.6;   // PLACEHOLDER
fpc_hole_from_con = 9.5;   // PLACEHOLDER
fpc_hole_spacing  = 10;    // PLACEHOLDER
fpc_hdr_from_con  = 18.5;  // PLACEHOLDER
fpc_conn_h        = 2.0;
ffc_w             = 3.5;   // flat cable width

// --- Board mounting on the mast ---
board_screw_d = 2.2;   // pilot hole for M2.5 (or M2) self-tapping screws, 6-8 mm long
standoff_d    = 5;     // standoff bosses around the screw holes
fpc_standoff  = 3;     // FPC-4P underside off the mast (pin ends behind it)
dht_standoff  = 3;     // DHT20 underside off the mast (solder joints behind it)
fpc_lift      = 3;     // FPC-4P connector end above the base plate (room to work the cable latch)
mast_t        = 3;
mast_w        = 17;

// --- Shield ---
ring_n      = 5;     // louvre rings
ring_h      = 12;    // height of one ring (= the stacking pitch)
louvre_r    = 44;    // outer radius at the bottom edge of each ring
louvre_in   = 10;    // the shell slopes inwards by this much over ring_h (keep the slope <= 45 deg)
shell_t     = 1.6;   // shell thickness, measured across the slope (4 perimeters at 0.4 mm)
fin_t       = 1.6;   // ribs between the rod bosses and the shell
roof_over   = 4;     // the roof skirt reaches this much further out than the rings
roof_h      = 15;
roof_t      = 2.4;
plate_t     = 3;

// --- Rods ---
rod_type   = "pin";  // "pin" = printed pins (below), "m3" = M3 threaded rod or M3 screws
rod_d      = 3;      // sets the rod holes in all parts: rod_d + rod_clear
rod_clear  = 0.4;
rod_r      = 26;     // rod circle radius
rod_angles = [90, 210, 330];
boss_d     = 7;
nut_af     = 5.5;    // M3 nut across flats
nut_h      = 2.4;
nut_pocket = 6.4;    // nut pockets in the stand, open at the bottom (deep enough to push the nut up
                     // onto a screw that ends above the stand's bottom face)
screw_len  = 90;     // if you use screws instead of threaded rod: M3 x screw_len, head on the roof

// --- Printed pins (rod_type = "pin") ---
pin_d       = 2.8;   // pin diameter, in the 3.4 mm rod holes (3.2 was too tight: printed holes come out small)
pin_flat    = 0.3;   // flat along the pin's underside, so it lies on the bed
pin_head_d  = 7;     // head, rests on the roof
pin_head_h  = 2;
pin_nut_af  = 5.6;   // printed hex nut across flats (the stand's pockets are 5.8)
pin_press   = 0.15;  // the nut's hole is this much smaller than the pin: press fit

// --- Stand ---
stand_h      = 15;   // lift above the sill (room for the cable's drip loop to turn up into the shield)
stand_ring_w = 12;   // width of the flat foot ring (also the area for double-sided tape)
stand_t      = 2.4;

// --- Base plate vents ---
plate_vent_d     = 5;
plate_vent_pitch = 8;

// ---------------- Derived values ----------------
slope = atan(louvre_in / ring_h);
shell_th = shell_t / cos(slope);           // horizontal wall thickness of the sloped shell
top_r = louvre_r - louvre_in;              // outer radius at the top edge of each ring
core_r = top_r - shell_th;                 // free radius inside the rings at their narrowest
roof_slope = atan((louvre_r + roof_over - top_r) / roof_h);
rod_hole_d = rod_d + rod_clear;
rods = [for (a = rod_angles) [rod_r * cos(a), rod_r * sin(a)]];

// mast: front face (FPC side) at x = mast_x1, back face (DHT side) at x = mast_x1 - mast_t.
// Placed so the boards with their plugs and wire bends are centred on the axis.
front_reach = fpc_inside ? fpc_standoff + fpc_t + header_spacer_h + dupont_housing_l + wire_bend : 0;
back_reach  = mast_t + dht_standoff + dht_t + dht_body[2];
mast_x1 = (back_reach - front_reach) / 2;
mast_x0 = mast_x1 - mast_t;
elec_x  = [mast_x0 - dht_standoff - dht_t - dht_body[2], mast_x1 + front_reach];  // occupied X range
elec_y  = max(mast_w, fpc_w, dht_w) / 2;                                        // occupied half width

// heights above the base plate's underside
fpc_z0 = plate_t + fpc_lift;                 // FPC-4P connector end
fpc_z1 = fpc_z0 + fpc_l;
fpc_holes_z = fpc_z0 + fpc_hole_from_con;
fpc_hdr_z = fpc_z0 + fpc_hdr_from_con;
fpc_x  = mast_x1 + fpc_standoff;             // FPC-4P underside
dht_z0 = plate_t + dht_hdr_reach + dupont_housing_l + wire_bend;  // DHT20 header end (plugs hang below)
dht_z1 = dht_z0 + dht_l;
dht_hole_z = dht_z0 + dht_hole_from_hdr;
dht_x  = mast_x0 - dht_standoff;             // DHT20 underside
mast_h = dht_z1 - 1;                         // mast top (above the plate underside)
ffc_slot = [fpc_x + fpc_t + fpc_conn_h / 2, 0];  // cable slot centre, right below the connector opening
inner_h = plate_t + ring_n * ring_h;        // roof underside
stack_h = stand_h + plate_t + ring_n * ring_h + roof_h;   // stand bottom to roof top
rod_len = stack_h + nut_h + 1;     // threaded rod: nut on the roof, the other one in the stand pocket
pin_len = stack_h - 1;             // printed pin: head on the roof, end 1 mm above the stand's bottom face
pin_nut_h = nut_pocket - 0.4;      // printed nut, pushed up into the pocket
dht_plug_x = dht_x - dht_t - dupont_w / 2;          // DHT20 Dupont plugs hang down here
wire_hole = [mast_x0 - 6 - wire_hole_d / 2 - 1, 0]; // just past the mast foot, below the DHT20 side

// ---------------- Checks ----------------
assert(slope <= 45.01, "Louvre slope above 45 deg: the rings need supports");
assert(roof_slope <= 45.01, "Roof skirt slope above 45 deg: increase roof_h or reduce roof_over");
assert(rod_r + boss_d / 2 < core_r - 0.5, "Rod bosses stick out of the louvre shells");
assert(norm([max(abs(elec_x[0]), abs(elec_x[1])), elec_y]) < core_r - 2,
       "Boards and plugs do not fit inside the louvre rings");
for (p = rods)
    assert(abs(p[1]) - boss_d / 2 > elec_y + 0.5 || p[0] - boss_d / 2 > elec_x[1] + 0.5 || p[0] + boss_d / 2 < elec_x[0] - 0.5,
           "A rod boss collides with the boards");
assert(dht_z1 < inner_h - 3, "DHT20 reaches into the roof: add a ring or reduce the gaps");

echo(str("Shield: ", 2 * (louvre_r + roof_over), " mm diameter, ",
         stand_h + inner_h + roof_h, " mm tall incl. stand"));
echo(str("Free radius inside the rings: ", core_r, " mm; boards and plugs need ",
         norm([max(abs(elec_x[0]), abs(elec_x[1])), elec_y]), " mm"));
assert(rod_type != "m3" || (stack_h - screw_len >= 0 && stack_h - screw_len <= nut_pocket - nut_h),
       str("M3 x ", screw_len, " screws don't reach a nut in the stand pocket (stack is ", stack_h, " mm)"));
assert(pin_d < rod_d + rod_clear - 0.1, "Pins too thick for the rod holes");
assert(pin_nut_h - 1 > 3, "Too little of the pin in the printed nut");
assert(norm(wire_hole) + wire_hole_d / 2 < rod_r - stand_ring_w / 2 - 1 || fpc_inside,
       "Wire hole sits above the stand's foot ring");
if (rod_type == "m3")
    echo(str("Rods: 3 x M3 threaded rod, ", rod_len, " mm, with a nut at each end; or 3 x M3 x ", screw_len,
             " screws, head on the roof, nut in the stand pocket"));
else
    echo(str("Rods: 3 printed pins, ", pin_len, " mm plus a ", pin_head_h, " mm head, and 3 printed hex nuts"));
echo(str("Print ", ring_n, " rings"));

// ---------------- Helpers ----------------

// teardrop cross-section (for features along X on a vertical face):
// point_up = true for holes (no overhang at the top), false for bosses (no overhang below)
module teardrop_2d(d, point_up) {
    hull() {
        circle(d = d);
        translate([0, (point_up ? 1 : -1) * d / 2 * sqrt(2)]) square(0.01, center = true);
    }
}
// along +X from x = 0 to x = l, centred on y/z = 0
module teardrop_x(d, l, point_up) {
    rotate([90, 0, 90]) linear_extrude(height = l) teardrop_2d(d, point_up);
}

module rod_holes(h) {
    for (p = rods) translate([p[0], p[1], -0.1]) cylinder(d = rod_hole_d, h = h + 0.2);
}

// sloped shell with bosses and ribs, z = 0..h, outer radius r0 at the bottom, r1 at the top
module louvre_shell(r0, r1, h, th) {
    difference() {
        cylinder(h = h, r1 = r0, r2 = r1);
        translate([0, 0, -0.01]) cylinder(h = h + 0.02, r1 = r0 - th, r2 = r1 - th);
    }
    for (a = rod_angles) rotate([0, 0, a]) {
        translate([rod_r, 0, 0]) cylinder(d = boss_d, h = h);
        intersection() {
            translate([rod_r, -fin_t / 2, 0]) cube([r0, fin_t, h]);
            cylinder(h = h, r1 = r0 - th / 2, r2 = r1 - th / 2);
        }
    }
}

// ---------------- Parts (assembled positions) ----------------

module ring() {   // z = 0..ring_h
    difference() {
        louvre_shell(louvre_r, top_r, ring_h, shell_th);
        rod_holes(ring_h);
    }
}

module roof() {   // z = 0..roof_h, solid disc at the top
    difference() {
        union() {
            louvre_shell(louvre_r + roof_over, top_r, roof_h, shell_th);
            translate([0, 0, roof_h - roof_t]) cylinder(r = top_r, h = roof_t);
        }
        rod_holes(roof_h);
    }
}

module stand() {   // z = 0..stand_h, below the base plate
    difference() {
        union() {
            difference() {
                cylinder(r = rod_r + stand_ring_w / 2, h = stand_t);
                translate([0, 0, -0.1]) cylinder(r = rod_r - stand_ring_w / 2, h = stand_t + 0.2);
            }
            for (p = rods) translate([p[0], p[1], 0]) cylinder(d1 = boss_d + 3, d2 = boss_d, h = stand_h);
        }
        rod_holes(stand_h);
        // nut pockets, open at the bottom face
        for (p = rods) translate([p[0], p[1], -0.1]) cylinder(d = (nut_af + 0.3) / cos(30), h = nut_pocket, $fn = 6);
    }
}

module base() {   // z = 0..mast_h
    vents = [for (x = [-louvre_r : plate_vent_pitch : louvre_r], y = [-louvre_r : plate_vent_pitch : louvre_r])
                 if (norm([x, y]) < top_r - plate_vent_d / 2 - 2
                     && !(x > mast_x0 - 9 && x < mast_x1 + fpc_standoff + 6 && abs(y) < mast_w / 2 + 6)
                     && min([for (p = rods) norm([x, y] - p)]) > boss_d / 2 + plate_vent_d / 2 + 1
                     && (fpc_inside || norm([x, y] - wire_hole) > wire_hole_d / 2 + plate_vent_d / 2 + 1))
                     [x, y]];
    difference() {
        union() {
            cylinder(r = top_r, h = plate_t);
            // mast with a 45 deg foot
            translate([mast_x0, -mast_w / 2, 0]) cube([mast_t, mast_w, mast_h]);
            hull() {
                translate([mast_x0, -mast_w / 2, plate_t]) cube([mast_t, mast_w, 6]);
                translate([mast_x0 - 6, -mast_w / 2 - 4, plate_t - 0.01]) cube([mast_t + 6 + 2.5, mast_w + 8, 0.01]);
            }
            // FPC-4P standoffs (front), DHT20 standoffs (back: one at the hole, one rest at the far end)
            if (fpc_inside) for (sy = [-1, 1]) translate([mast_x1 - 0.01, sy * fpc_hole_spacing / 2, fpc_holes_z])
                teardrop_x(standoff_d, fpc_standoff + 0.01, false);
            translate([dht_x, 0, dht_hole_z]) teardrop_x(standoff_d, dht_standoff + 0.01, false);
            translate([dht_x, 0, dht_z1 - 2.5]) teardrop_x(4, dht_standoff + 0.01, false);
        }
        rod_holes(plate_t);
        // flat cable slot below the FPC-4P connector, rounded so the cable isn't cut
        if (fpc_inside) translate([ffc_slot[0], 0, -0.1]) hull() for (sy = [-1, 1])
            translate([0, sy * (ffc_w / 2 + 0.5), 0]) cylinder(d = 2.5, h = plate_t + 0.2, $fn = 24);
        // hole for the Dupont wires from the FPC-4P outside, with rounded edges
        if (!fpc_inside) translate([wire_hole[0], wire_hole[1], 0]) {
            translate([0, 0, -0.1]) cylinder(d = wire_hole_d, h = plate_t + 0.2);
            translate([0, 0, -0.01]) cylinder(d1 = wire_hole_d + 1.6, d2 = wire_hole_d, h = 0.8);
            translate([0, 0, plate_t - 0.79]) cylinder(d1 = wire_hole_d, d2 = wire_hole_d + 1.6, h = 0.8);
        }
        for (v = vents) translate([v[0], v[1], -0.1]) cylinder(d = plate_vent_d, h = plate_t + 0.2);
        // screw holes through the standoffs and the mast
        if (fpc_inside) for (sy = [-1, 1]) translate([mast_x0 - 0.1, sy * fpc_hole_spacing / 2, fpc_holes_z])
            teardrop_x(board_screw_d, mast_t + fpc_standoff + 0.2, true);
        translate([dht_x - 0.1, 0, dht_hole_z]) teardrop_x(board_screw_d, mast_t + dht_standoff + 0.2, true);
    }
}

// printed pin, assembled orientation: z = 0 (bottom end) .. pin_len, head on top
module pin() {
    cylinder(d1 = pin_d - 0.8, d2 = pin_d, h = 0.4);
    translate([0, 0, 0.39]) cylinder(d = pin_d, h = pin_len - 0.39);
    translate([0, 0, pin_len - 0.01]) cylinder(d = pin_head_d, h = pin_head_h);
}
// lying along +X with a flat underside on the bed
module pin_print() {
    difference() {
        translate([0, 0, pin_d / 2 - pin_flat]) rotate([0, 90, 0]) pin();
        translate([-1, -pin_head_d, -pin_head_d]) cube([pin_len + pin_head_h + 2, 2 * pin_head_d, pin_head_d]);
    }
}
module pin_nut() {   // z = 0..pin_nut_h
    difference() {
        cylinder(d = pin_nut_af / cos(30), h = pin_nut_h, $fn = 6);
        translate([0, 0, -0.1]) cylinder(d = pin_d - pin_press, h = pin_nut_h + 0.2, $fn = 24);
        translate([0, 0, -0.01]) cylinder(d1 = pin_d + 0.4, d2 = pin_d - pin_press, h = 0.5, $fn = 24);
    }
}
module pins_print() {
    for (i = [0 : 2]) translate([0, i * (pin_head_d + 3), 0]) pin_print();
    for (i = [0 : 2]) translate([pin_len + pin_head_h + 8, i * (pin_head_d + 3), 0]) pin_nut();
}

// ---------------- Preview dummies (not printed) ----------------

module fpc_dummy() {
    color("SeaGreen") translate([fpc_x, -fpc_w / 2, fpc_z0]) cube([fpc_t, fpc_w, fpc_l]);
    color("Beige") translate([fpc_x + fpc_t, -4, fpc_z0]) cube([fpc_conn_h, 8, 4]);
    for (dy = [-1.27, 1.27], dz = [-1.27, 1.27]) {
        color("#111") translate([fpc_x + fpc_t, dy - 1.27, fpc_hdr_z + dz - 1.27]) cube([header_spacer_h, 2.54, 2.54]);
        color("#444") translate([fpc_x + fpc_t + header_spacer_h, dy - 1.27, fpc_hdr_z + dz - 1.27]) cube([dupont_housing_l, 2.54, 2.54]);
    }
    // flat cable from below, with the drip loop
    color("Orange") {
        translate([ffc_slot[0] - 0.1, -ffc_w / 2, -stand_h - explode - 15]) cube([0.2, ffc_w, fpc_z0 + stand_h + explode + 15]);
    }
}

module dht_dummy() {
    color("#1a1a1a") translate([dht_x - dht_t, -dht_w / 2, dht_z0]) cube([dht_t, dht_w, dht_l]);
    color("#111") translate([dht_x - dht_t - dht_body[2], -dht_body[0] / 2, dht_z1 - dht_body_gap - dht_body[1]])
        cube([dht_body[2], dht_body[0], dht_body[1]]);
    for (i = [0 : 3]) color("#444")
        translate([dht_x - dht_t - 2.54, (i - 1.5) * 2.54 - 1.27, dht_z0 - dht_hdr_reach - dupont_housing_l]) cube([2.54, 2.54, dupont_housing_l]);
}

// Dupont wires from the FPC-4P outside, up through the plate to the DHT20's plugs
module wires_dummy() {
    plug_end = dht_z0 - dht_hdr_reach - dupont_housing_l;
    pts = [[wire_hole[0], 0, -stand_h - explode - 25], [wire_hole[0], 0, plate_t + 2],
           [dht_plug_x, 0, plug_end - wire_bend / 2], [dht_plug_x, 0, plug_end]];
    for (dy = [-1.5 : 1 : 1.5]) color(["Gold", "DodgerBlue", "OrangeRed", "Black"][dy + 1.5])
        for (k = [0 : len(pts) - 2])
            hull() for (q = [pts[k], pts[k + 1]]) translate(q + [0, dy * 1.4, 0]) sphere(d = 1.3, $fn = 8);
}

module assembly() {
    e = explode;
    color("White") translate([0, 0, -stand_h - e]) stand();
    color("WhiteSmoke") base();
    if (fpc_inside) fpc_dummy(); else wires_dummy();
    dht_dummy();
    if (rod_type == "pin" && e == 0) for (p = rods) {   // pins only fit the closed stack
        color("LightGray") translate([p[0], p[1], -stand_h - e + 1]) pin();
        color("DarkGray") translate([p[0], p[1], -stand_h - e + 0.4]) pin_nut();
    }
    for (k = [0 : ring_n - 1]) color(k % 2 ? "White" : "GhostWhite", 0.9)
        translate([0, 0, plate_t + k * (ring_h + e) + e]) ring();
    color("White") translate([0, 0, plate_t + ring_n * (ring_h + e) + e]) roof();
}

module roof_print() { translate([0, 0, roof_h]) rotate([180, 0, 0]) roof(); }

gap = 2 * (louvre_r + roof_over) + 10;
if (view == "assembly") assembly();
else if (view == "section") difference() { assembly(); translate([-100, -100, -100]) cube([200, 100, 300]); }
else if (view == "stand") stand();
else if (view == "base") base();
else if (view == "ring") ring();
else if (view == "roof") roof_print();
else if (view == "pins") pins_print();
else {
    stand();
    translate([gap, 0, 0]) base();
    translate([2 * gap, 0, 0]) ring();
    translate([3 * gap, 0, 0]) roof_print();
    if (rod_type == "pin") translate([-gap / 2, -gap, 0]) pins_print();
}
