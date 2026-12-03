// Somfy-blinds controller enclosure: NodeMCU-32S + CC1101 433 MHz module ("433M V2.0")
// Wall box for the ESPHome device "somfy-blinds". Base screwed to the wall, snap-on lid.
//
// Layout (seen from the room, box on the wall):
//   - NodeMCU-32S on the left, chip side towards the lid, USB-C at the bottom.
//   - CC1101 on the right, beside the NodeMCU's right header (where 7 of the 8 wires go),
//     header at its bottom end, SMA jack at the top. The antenna points up out of the box.
//   - Both boards have their pins facing down (towards the wall). They stand on pillars
//     so the female Dupont jumpers hang below them; the wires run in the space underneath.
//   - The antenna slot (top wall) and the USB-C slot (bottom wall) are open towards the lid:
//     the CC1101 drops in with the antenna already screwed on, and the NodeMCU drops in
//     (or lifts out) with the USB cable still plugged in. The lid closes both slots.
//
// Coordinates (assembled, on the wall): X = along the wall to the right, Y = up,
// Z = out of the wall towards the room. The base floor lies at z = 0..floor_t.
//
// Print: base floor-down, lid outer face down ("print" view lays both out like that).
// No supports needed.

use <lib/enclosure-parts.scad>

$fn = 48;

// --- View ---
view    = "print";  // "print" = base + lid side by side, "base" / "lid" = one part (print orientation),
                    // "assembly" = preview with boards
explode = 25;       // lid lift in the assembly view (0 = closed)

// --- Jumper wires (female-female Dupont) ---
jumper_len       = 100;   // total jumper length including both housings (10 cm)
header_spacer_h  = 2.5;   // plastic spacer of the pin headers, below the PCB
dupont_housing_l = 14;    // length of a female Dupont housing
dupont_w         = 2.54;  // housing cross-section
wire_bend        = 6;     // room below the housings for the wires to bend sideways

// --- NodeMCU-32S (Ai-Thinker footprint, USB-C variant) ---
nm_l            = 48.3;   // PCB length (antenna end at the top, USB-C at the bottom)
nm_w            = 25.4;   // PCB width
nm_t            = 1.6;    // PCB thickness
nm_row_spacing  = 22.86;  // centre distance of the two pin rows (0.9")
nm_pitch        = 2.54;
nm_pins         = 19;     // pins per row
nm_comp_h       = 4.0;    // tallest part on the chip side (buttons, USB-C, module)
nm_pin_tip_h    = 2.5;    // pin ends sticking out above the PCB
nm_module_w     = 18;     // ESP32-WROOM-32 module
nm_module_l     = 25.5;
nm_module_h     = 3.1;    // module height above the PCB top
nm_module_ant   = 6.5;    // PCB-antenna part of the module (top end, no metal shield)
nm_usb_overhang = 1.0;    // USB-C receptacle sticks out this far beyond the bottom PCB edge
nm_usb_axis_h   = 1.6;    // USB-C axis above the PCB top (top-mounted receptacle, 3.2 mm tall)
nm_btn_dx       = 9.0;    // BOOT (left) and EN (right): centre distance from the board centre line
                          // (first print at 7.5 was 1-2 mm too far in)
nm_btn_y        = 3.5;    // button centres above the bottom (USB) PCB edge

// --- CC1101 "433M V2.0" (2x4 header at one short edge, SMA at the other) ---
cc_l             = 28;    // PCB length (header edge to SMA edge)
cc_w             = 15;    // PCB width
cc_t             = 1.6;
cc_comp_h        = 2.0;   // tallest part on the top side (crystal)
cc_hole_d        = 2.5;   // the two mounting holes near the SMA edge
cc_hole_from_sma = 8;     // hole centres measured from the SMA edge
cc_hole_spacing  = 10;    // centre distance of the two holes (centred on the width)
cc_pegs          = true;  // locating pegs in the mounting holes (false = flat pillar tops)
cc_peg_d         = cc_hole_d - 0.15; // straight peg, snug in the hole (raise it if the board still wobbles)
cc_lip_w         = 1.5;   // lip beside the CC1101's left edge on the left pillar (0 = none)
cc_right_clear   = 0.3;   // CC1101 right edge to the right wall (the wall is the right-hand stop)
sma_flange_l     = 2.0;   // SMA jack flange beyond the PCB edge; the wall starts right after it
sma_axis_h       = 0.6;   // SMA axis above the CC1101 PCB top
sma_jack_d       = 6.4;   // SMA jack body/thread where it passes the wall (1/4"-36 thread = 6.35 mm);
                          // the antenna's coupling nut stays outside the wall
sma_clear        = 0.3;   // clearance per side around the jack in the slot
sma_clamp        = true;  // tongue on the lid with a half-round notch that holds the jack from above
sma_clamp_gap    = 1.0;   // tongue ends this far above the jack axis (avoids paper-thin tips)
cc_gap           = 5;     // gap between NodeMCU and CC1101 PCB edges

// --- USB-C cable (plug overmould) ---
usb_plug_w = 11.0;  // measured on the cable in use (v2 used 12.5 x 7 and left a visible gap)
usb_plug_h = 6.0;
usb_plug_r = 2.0;   // overmould corner radius
usb_clear  = 0.3;   // clearance around the overmould in the slot
usb_clamp_gap = 0.1; // gap between the lid tongue and the top of the plug (0 = light clamp)

// --- Enclosure ---
wall          = 2.0;
floor_t       = 3.0;   // thicker floor for the countersunk wall screw
lid_t         = 2.0;
corner_r      = 3;
pcb_clear     = 0.5;   // gap between PCB edges and walls
nm_side_clear = 1.0;   // left gap: keeps the lid skirt clear of the NodeMCU's header pins
top_gap       = 1.0;   // gap between the tallest part and the lid
fit           = 0.2;   // clearance per side for lid skirt and slot tongues
pillar_d      = 5;     // board support pillars (flared to pillar_d + 2 at the floor)

// --- Lid snap fit ---
skirt_h     = 4;     // skirt inside the side walls
skirt_t     = 1.2;
snap_depth  = 0.7;   // ridge height on the skirt; engages snap_depth - fit into the wall groove (v2: 0.5 was a bit soft)
snap_len    = 20;
hold_gap    = 0.2;   // gap between the lid's hold-down posts and the boards
hold_d      = 3.5;   // hold-down post diameter
pry_notch_w = 10;    // notch in the bottom wall's rim to lever the lid off
pry_notch_h = 1.5;

// --- Wall screw (one, centred) ---
screw_d      = 4;    // 4 mm countersunk wood screw (e.g. 4 x 30 with a 6 mm wall plug)
screw_head_d = 8;
screw_clear  = 0.5;

// --- Ventilation ---
lid_vent_n     = 4;   // slots in the lid over the ESP32 module (heat source)
lid_vent_l     = 16;
lid_vent_w     = 2;
lid_vent_pitch = 6;
side_vent_n     = 3;  // slots in each side wall, low (intake) and high (exhaust) group
side_vent_w     = 2;
side_vent_l     = 12;
side_vent_pitch = 4.5;

// --- BOOT / EN access ---
button_holes  = true;  // holes in the lid for a paperclip
button_hole_d = 4.0;

// ---------------- Derived values ----------------
dupont_below_pcb = header_spacer_h + dupont_housing_l;

nm_x0 = wall + nm_side_clear;                      // NodeMCU PCB left edge
nm_y0 = wall + nm_usb_overhang + pcb_clear;        // NodeMCU PCB bottom (USB) edge
nm_xc = nm_x0 + nm_w / 2;
inner_top = nm_y0 + nm_l + pcb_clear;              // inner face of the top wall
out_l = inner_top + wall;

cc_x0 = nm_x0 + nm_w + cc_gap;                     // CC1101 PCB left edge
cc_y1 = inner_top - sma_flange_l;                  // CC1101 SMA edge
cc_y0 = cc_y1 - cc_l;                              // CC1101 header edge
cc_xc = cc_x0 + cc_w / 2;
out_w = cc_x0 + cc_w + cc_right_clear + wall;
sma_slot_w = sma_jack_d + 2 * sma_clear;

pcb_z  = floor_t + dupont_below_pcb + wire_bend;   // underside of both PCBs
nm_top = pcb_z + nm_t;
cc_top = pcb_z + cc_t;
sma_z  = cc_top + sma_axis_h;
usb_z  = nm_top + nm_usb_axis_h;
usb_cut_w = usb_plug_w + 2 * usb_clear;
usb_cut_h = usb_plug_h + 2 * usb_clear;

// rim = top of the base walls = inner face of the lid
rim = max(nm_top + nm_comp_h + top_gap,
          sma_z + sma_slot_w / 2 + 0.6,
          usb_z + usb_cut_h / 2 + 0.6,
          cc_top + cc_comp_h + skirt_h + 0.2);  // lid skirt passes over the CC1101's right edge
out_h = rim + lid_t;

// header pin positions (pin 1 = antenna end / top)
function nm_pin_y(k) = nm_y0 + nm_l / 2 + (nm_pins - 1) / 2 * nm_pitch - (k - 1) * nm_pitch;
nm_left_x  = nm_xc - nm_row_spacing / 2;
nm_right_x = nm_xc + nm_row_spacing / 2;
// CC1101 header: odd pins in the row next to the header edge, pin 1 closest to the NodeMCU
function cc_pin(p) = [cc_x0 + 3.4 + floor((p - 1) / 2) * 2.54, cc_y0 + 1.75 + ((p - 1) % 2) * 2.54];

// wires: [CC1101 pin, NodeMCU side (-1 left / 1 right), NodeMCU header position]
wires = [[2, -1, 1], [1, 1, 1], [6, 1, 2], [7, 1, 8], [5, 1, 9], [4, 1, 10], [8, 1, 12], [3, 1, 13]];
function nm_pin(side, k) = [side < 0 ? nm_left_x : nm_right_x, nm_pin_y(k)];
// conservative wire length: both housings + straight run below the boards + two bends
function wire_len(w) = 2 * dupont_housing_l + 2 * wire_bend + norm(cc_pin(w[0]) - nm_pin(w[1], w[2]));
longest_wire = max([for (w = wires) wire_len(w)]);

// board supports: 4 pillars under the NodeMCU (between the pin rows), 2 under the CC1101 (with pegs)
nm_pillar_dx = 6;
nm_pillars = [for (sx = [-1, 1], y = [nm_y0 + 9, nm_y0 + nm_l - 4]) [nm_xc + sx * nm_pillar_dx, y]];
cc_holes   = [for (sx = [-1, 1]) [cc_xc + sx * cc_hole_spacing / 2, cc_y1 - cc_hole_from_sma]];
cc_pillar_d = cc_hole_d + 3;

module_yc = nm_y0 + nm_l - nm_module_ant - (nm_module_l - nm_module_ant) / 2; // shield centre
screw_pos = [out_w / 2, out_l / 2];
side_vent_y = [wall + 9, cc_y0 + cc_l / 2 + 4];  // centres of the low and high vent groups
side_vent_z = (floor_t + pcb_z) / 2;

// ---------------- Checks ----------------
assert(nm_pillar_dx + pillar_d / 2 < nm_row_spacing / 2 - dupont_w / 2 - 0.5,
       "NodeMCU pillars collide with the Dupont housings");
assert(wall + fit + skirt_t < nm_left_x - 0.32 - 0.3, "Lid skirt hits the NodeMCU's left header pins");
assert(rim - skirt_h > cc_top + cc_comp_h, "Lid skirt hits the CC1101 components");
assert(sma_z - sma_slot_w / 2 > floor_t + 2, "Antenna slot reaches into the floor");
assert(cc_x0 - fit - cc_lip_w > nm_x0 + nm_w + 1, "CC1101 edge lip runs into the NodeMCU");
assert(cc_peg_d < cc_hole_d, "CC1101 pegs are wider than the mounting holes");
assert(usb_z - usb_cut_h / 2 > floor_t + 2, "USB slot reaches into the floor");
assert(longest_wire <= jumper_len,
       str("Longest wire needs about ", longest_wire, " mm but the jumpers are ", jumper_len, " mm"));
for (p = concat(nm_pillars, cc_holes))
    assert(norm(p - screw_pos) > (screw_head_d + 2 + pillar_d + 2) / 2,
           "Wall screw too close to a board pillar (no screwdriver access)");
assert(side_vent_y[1] + (side_vent_n - 1) / 2 * side_vent_pitch + side_vent_w < out_l - wall - corner_r,
       "High side vents run into the top wall");

echo(str("Outer size: ", out_w, " x ", out_l, " x ", out_h, " mm (W x H on the wall x depth)"));
echo(str("PCB underside ", pcb_z, " mm above the back, Dupont housings end ", pcb_z - dupont_below_pcb, " mm above it"));
echo(str("Longest jumper path (estimate): ", longest_wire, " mm of ", jumper_len, " mm; slack ",
         jumper_len - longest_wire, " mm"));
echo(str("Wall screw: ", screw_d, " mm countersunk (head <= ", screw_head_d, " mm) at the box centre"));

// ---------------- Base ----------------

module side_vents(x) {
    for (y = side_vent_y)
        translate([x, y, side_vent_z]) rotate([0, 90, 0])
            rotate([0, 0, 90]) vent_slots(side_vent_n, side_vent_l, side_vent_w, side_vent_pitch, wall + 0.2);
}

module base() {
    difference() {
        union() {
            difference() {
                rounded_box([out_w, out_l, rim], corner_r);
                translate([wall, wall, floor_t])
                    rounded_box([out_w - 2 * wall, out_l - 2 * wall, rim], max(0.5, corner_r - wall));
            }
            // NodeMCU pillars
            for (p = nm_pillars) translate([p[0], p[1], 0])
                cylinder(d1 = pillar_d + 2, d2 = pillar_d, h = pcb_z);
            // CC1101 pillars with locating pegs (straight, chamfered tip, flush with the PCB top)
            for (p = cc_holes) translate([p[0], p[1], 0]) {
                cylinder(d1 = cc_pillar_d + 2, d2 = cc_pillar_d, h = pcb_z);
                if (cc_pegs) translate([0, 0, pcb_z - 0.01]) {
                    cylinder(d = cc_peg_d, h = cc_t - 0.6);
                    translate([0, 0, cc_t - 0.61]) cylinder(d1 = cc_peg_d, d2 = cc_peg_d - 0.6, h = 0.4);
                }
            }
            // lip along the CC1101's left edge, joined to the left pillar (the right wall stops the other edge)
            if (cc_lip_w > 0) {
                lip_x = cc_x0 - fit - cc_lip_w;
                p = cc_holes[0];
                hull() {
                    translate([p[0], p[1], 0]) cylinder(d1 = cc_pillar_d + 2, d2 = cc_pillar_d, h = pcb_z);
                    translate([lip_x, p[1] - 2.5, 0]) cube([cc_lip_w, 5, pcb_z]);
                }
                translate([lip_x, p[1] - 2.5, pcb_z - 0.01]) cube([cc_lip_w, 5, cc_t]);
            }
        }

        // wall screw, head inside
        translate([screw_pos[0], screw_pos[1], 0])
            countersunk_hole(floor_t, screw_d + screw_clear, screw_head_d);

        // antenna slot in the top wall, open towards the lid
        translate([cc_xc, out_l - wall - 0.1, 0]) rotate([-90, 0, 0])
            linear_extrude(height = wall + 0.2) hull() {
                translate([0, -sma_z]) circle(d = sma_slot_w);
                translate([-sma_slot_w / 2, -rim - 1]) square([sma_slot_w, 0.01]);
            }

        // USB-C slot in the bottom wall, open towards the lid
        translate([nm_xc, -0.1, 0]) rotate([-90, 0, 0])
            linear_extrude(height = wall + 0.2) hull() {
                translate([0, -usb_z]) offset(r = usb_plug_r + usb_clear) offset(delta = -usb_plug_r)
                    square([usb_plug_w, usb_plug_h], center = true);
                translate([-usb_cut_w / 2, -rim - 1]) square([usb_cut_w, 0.01]);
            }

        // snap grooves for the lid ridges
        translate([wall, out_l / 2, rim - skirt_h / 2]) rotate([0, 0, 90]) snap_ridge(snap_len + 2, snap_depth);
        translate([out_w - wall, out_l / 2, rim - skirt_h / 2]) rotate([0, 0, -90]) snap_ridge(snap_len + 2, snap_depth);

        // pry notch in the bottom wall's rim (right of the USB slot)
        translate([(cc_xc + out_w - wall) / 2 - pry_notch_w / 2 - 2, -0.1, rim - pry_notch_h])
            cube([pry_notch_w, wall + 0.2, pry_notch_h + 0.1]);

        // ventilation
        side_vents(-0.1);
        side_vents(out_w - wall - 0.1);
    }
}

// ---------------- Lid (assembled position: plate at z = rim .. rim + lid_t) ----------------

module lid() {
    difference() {
        union() {
            translate([0, 0, rim]) rounded_box([out_w, out_l, lid_t], corner_r);
            // skirts inside the side walls, with snap ridges
            for (side = [0, 1]) {
                x = side == 0 ? wall + fit : out_w - wall - fit - skirt_t;
                translate([x, wall + fit + corner_r, rim - skirt_h])
                    cube([skirt_t, out_l - 2 * (wall + fit + corner_r), skirt_h + 0.01]);
            }
            translate([wall + fit, out_l / 2, rim - skirt_h / 2]) rotate([0, 0, 90]) snap_ridge(snap_len, snap_depth);
            translate([out_w - wall - fit, out_l / 2, rim - skirt_h / 2]) rotate([0, 0, -90]) snap_ridge(snap_len, snap_depth);

            // tongues closing the tops of the antenna and USB slots
            // antenna: down to just above the jack axis, with a half-round notch that clamps the jack
            sma_tongue_z = sma_clamp ? sma_z + sma_clamp_gap : sma_z + sma_slot_w / 2;
            difference() {
                translate([cc_xc - sma_slot_w / 2 + fit, out_l - wall, sma_tongue_z])
                    cube([sma_slot_w - 2 * fit, wall, rim - sma_tongue_z + 0.01]);
                translate([cc_xc, out_l - wall - 1, sma_z]) rotate([-90, 0, 0])
                    cylinder(d = sma_jack_d + 0.2, h = wall + 2);
            }
            // USB-C: down onto the top of the plug, so the lid holds the cable in place
            usb_tongue_z = usb_z + usb_plug_h / 2 + usb_clamp_gap;
            if (rim - usb_tongue_z > 0.4)
                translate([nm_xc - usb_cut_w / 2 + fit, 0, usb_tongue_z])
                    cube([usb_cut_w - 2 * fit, wall, rim - usb_tongue_z + 0.01]);

            // hold-down posts: ESP32 module shield, CC1101 mounting-hole rings
            translate([nm_xc, module_yc, nm_top + nm_module_h + hold_gap])
                cylinder(d = hold_d, h = rim - nm_top - nm_module_h - hold_gap + 0.01);
            for (p = cc_holes) translate([p[0], p[1], cc_top + hold_gap])
                cylinder(d = hold_d, h = rim - cc_top - hold_gap + 0.01);
        }

        translate([nm_xc, module_yc, rim - 0.1])
            vent_slots(lid_vent_n, lid_vent_l, lid_vent_w, lid_vent_pitch, lid_t + 0.2);

        if (button_holes)
            for (sx = [-1, 1]) translate([nm_xc + sx * nm_btn_dx, nm_y0 + nm_btn_y, rim - 0.1]) {
                cylinder(d = button_hole_d, h = lid_t + 0.2);
                translate([0, 0, lid_t - 0.6]) cylinder(d1 = button_hole_d, d2 = button_hole_d + 1.4, h = 0.71);
            }
    }
}

// ---------------- Preview dummies (not printed) ----------------

module nodemcu_dummy() {
    color("#222") translate([nm_x0, nm_y0, pcb_z]) cube([nm_w, nm_l, nm_t]);
    color("Silver") translate([nm_xc - nm_module_w / 2, nm_y0 + nm_l - nm_module_l, nm_top])
        cube([nm_module_w, nm_module_l - nm_module_ant, nm_module_h]);
    color("#333") translate([nm_xc - nm_module_w / 2, nm_y0 + nm_l - nm_module_ant, nm_top]) cube([nm_module_w, nm_module_ant, 0.8]);
    color("Silver") translate([nm_xc - 4.5, nm_y0 - nm_usb_overhang, nm_top]) cube([9, 7.3, 3.2]);
    for (sx = [-1, 1]) color("Gainsboro") translate([nm_xc + sx * nm_btn_dx - 1.75, nm_y0 + nm_btn_y - 1.75, nm_top]) cube([3.5, 3.5, 3]);
    for (x = [nm_left_x, nm_right_x], k = [1 : nm_pins]) {
        color("#111") translate([x - 1.27, nm_pin_y(k) - 1.27, pcb_z - header_spacer_h]) cube([2.54, 2.54, header_spacer_h]);
        color("Gold") translate([x - 0.32, nm_pin_y(k) - 0.32, pcb_z - header_spacer_h - 6]) cube([0.64, 0.64, 6 + header_spacer_h + nm_t + nm_pin_tip_h]);
    }
}

module cc1101_dummy() {
    color("RoyalBlue") difference() {
        translate([cc_x0, cc_y0, pcb_z]) cube([cc_w, cc_l, cc_t]);
        for (p = cc_holes) translate([p[0], p[1], pcb_z - 1]) cylinder(d = cc_hole_d, h = 4);
    }
    color("#111") translate([cc_xc - 2, cc_y0 + 12, cc_top]) cube([4, 4, 0.9]);
    for (p = [1 : 8]) {
        c = cc_pin(p);
        color("#111") translate([c[0] - 1.27, c[1] - 1.27, pcb_z - header_spacer_h]) cube([2.54, 2.54, header_spacer_h]);
    }
    // SMA jack + antenna
    translate([cc_xc, cc_y1, sma_z]) rotate([-90, 0, 0]) {
        color("Gold") translate([-3.2, -3.2, 0]) cube([6.4, 6.4, sma_flange_l]);
        jack_l = sma_flange_l + wall + 0.5;  // jack body runs through the wall, the nut sits outside
        color("Gold") cylinder(d = sma_jack_d, h = jack_l);
        color("Gold") translate([0, 0, jack_l]) cylinder(d = 9.2, h = 6, $fn = 6);
        color("#111") translate([0, 0, jack_l + 6]) cylinder(d = 7, h = 34);
        color("#111") translate([0, 0, jack_l + 40]) sphere(d = 7);
    }
}

module wiring_dummy() {
    for (w = wires) {
        a = cc_pin(w[0]);
        b = nm_pin(w[1], w[2]);
        for (p = [a, b]) color("#444") translate([p[0] - 1.27, p[1] - 1.27, pcb_z - dupont_below_pcb]) cube([2.54, 2.54, dupont_housing_l]);
        color("OrangeRed") hull() for (p = [a, b]) translate([p[0], p[1], pcb_z - dupont_below_pcb - wire_bend / 2]) sphere(d = 1.4, $fn = 8);
    }
}

module usb_plug_dummy() {
    color("DimGray") translate([nm_xc, nm_y0 - nm_usb_overhang - 0.5, usb_z]) rotate([90, 0, 0])
        linear_extrude(height = 25) offset(r = usb_plug_r) offset(delta = -usb_plug_r) square([usb_plug_w, usb_plug_h], center = true);
}

module assembly() {
    color("WhiteSmoke") base();
    nodemcu_dummy();
    cc1101_dummy();
    wiring_dummy();
    usb_plug_dummy();
    translate([0, 0, explode]) color("LightSteelBlue", 0.85) lid();
}

// lid flipped onto its outer face for printing
module lid_print() {
    translate([0, out_l, out_h]) rotate([180, 0, 0]) lid();
}

if (view == "assembly") assembly();
else if (view == "base") base();
else if (view == "lid") lid_print();
else {
    base();
    translate([out_w + 10, 0, 0]) lid_print();
}
