// Cellar climate monitor, indoor box: NodeMCU-32S + indoor DHT20-I2C + FPC-4P adapter 1 + green/red LED
// Wall box for the ESPHome device "cellar-climate-monitor". Base screwed or taped to the wall, snap-on lid.
//
// Layout (seen from the room, box on the wall):
//   - NodeMCU-32S on the left, chip side towards the lid, USB-C at the bottom. Its pins face the wall;
//     it stands on pillars so the 10 female Dupont jumpers hang below it (same as the somfy box).
//   - The USB-C plug sits inside the box below the NodeMCU; only the cable leaves through the bottom wall.
//   - Right column, top: FPC-4P adapter 1 lying flat, FFC connector at the top. The flat cable bends up
//     along the inside of the top wall and leaves through a shallow notch in the rim, under the lid.
//   - Right column, bottom: sensor chamber for the indoor DHT20-I2C, walled off from the rest of the box
//     and vented to the room through the right wall, the bottom wall and the lid. It sits below the ESP32,
//     so the board's warm air rises away from it. The module's in-line header points up; the Dupont plugs
//     pass through a notch in the chamber's top wall, and a tongue on the lid closes the notch.
//   - Green and red 3 mm LEDs press-fit in the lid, just above the sensor chamber.
//   - The DHT20 and the FPC-4P sit on pegs in their mounting holes; posts on the lid hold all boards down.
//
// Coordinates (assembled, on the wall): X = along the wall to the right, Y = up,
// Z = out of the wall towards the room. The base floor lies at z = 0..floor_t.
//
// Print: base floor-down, lid outer face down ("print" view lays both out like that).
// No supports needed.
//
// Values marked PLACEHOLDER were estimated from photos. Check them against the real boards
// (or after the test print) and correct them here.

use <lib/enclosure-parts.scad>

$fn = 48;

// --- View ---
view    = "print";  // "print" = base + lid side by side, "base" / "lid" = one part (print orientation),
                    // "assembly" = preview with boards
explode = 25;       // lid lift in the assembly view (0 = closed)

// --- Jumper wires (female-female Dupont) ---
jumper_len       = 100;   // total jumper length including both housings (10 cm)
header_spacer_h  = 2.5;   // plastic spacer of the pin headers
dupont_housing_l = 14;    // length of a female Dupont housing
dupont_w         = 2.54;  // housing cross-section
wire_bend        = 6;     // room beyond the housings for the wires to bend sideways

// --- NodeMCU-32S (Ai-Thinker footprint, USB-C variant; values from the fitted somfy box) ---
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
nm_btn_dx       = 8.0;    // BOOT (left) and EN (right): centre distance from the board centre line (v2 print: 9.0 was 1 mm too far out)
nm_btn_y        = 2.5;    // button centres above the bottom (USB) PCB edge (v2 print: 3.5 was 1 mm too far from the USB end)

// --- AZ "DHT20-I2C" module (sensor body at one end, 4-pin in-line header at the other) ---
dht_l             = 28;    // PCB length (measured)
dht_w             = 13;    // PCB width (measured)
dht_t             = 1.6;
dht_hole_d        = 3.0;   // PLACEHOLDER: the single mounting hole, centred on the width
dht_hole_from_hdr = 6.0;   // PLACEHOLDER: hole centre from the header-end edge
dht_hdr_axis_h    = 1.27;  // PLACEHOLDER: pin axis of the in-line (right-angle) header above the PCB top
dht_hdr_reach     = 1.0;   // PLACEHOLDER: the plugged Dupont housings start this far past the PCB edge
dht_body          = [12, 15, 4];  // PLACEHOLDER: sensor body on the top side [across, along, height]
dht_body_gap      = 0.5;   // body end to the far PCB edge
dht_peg_d         = dht_hole_d - 0.3;

// --- "FPC-4P 0.5MM" adapter board (FFC connector at one end, 2x2 pin header near the other) ---
fpc_l             = 24;    // PCB length (measured)
fpc_w             = 15;    // PCB width (measured)
fpc_t             = 1.6;
fpc_hole_d        = 2.6;   // PLACEHOLDER: the two mounting holes
fpc_hole_from_con = 9.5;   // PLACEHOLDER: hole centres from the connector-end edge
fpc_hole_spacing  = 10.8;  // centre distance of the holes, across the width (v2 print: 10 put the inner hole about 0.8 mm off)
fpc_hdr_from_con  = 18.5;  // PLACEHOLDER: centre of the 2x2 header from the connector-end edge
fpc_conn_h        = 2.0;   // FFC connector height above the PCB top
fpc_peg_d         = fpc_hole_d - 0.5;   // v2 print: hole_d - 0.3 was a bit tight
fpc_peg_poke      = 1.5;   // the pegs stick out this far above the PCB, so the board stays on them while wiring
fpc_hdr_flat      = true;  // header pins bent flat: the Dupont plugs lie along the PCB, pointing at the sensor chamber
fpc_plug_axis_h   = 1.0;   // flat plugs: plug axis above the PCB top

// --- FFC (flat cable to the outdoor shield) ---
ffc_w       = 3.5;   // cable width (4 lanes at 0.5 mm pitch plus margins)
ffc_notch_w = 5.0;   // notch in the top wall's rim
ffc_notch_h = 0.6;   // notch depth (the cable is 0.1-0.3 mm thick)

// --- LEDs (green + red, back-to-back with one 220 ohm resistor) ---
led_d       = 5.0;   // 5 mm LEDs (3.1 mm holes were 1-2 mm too small on the test print)
led_fit     = 0.1;   // hole = led_d + led_fit (press fit; the LED's flange stops it inside)
led_flange_d = 5.8;
led_body_l  = 8.6;   // flange to dome tip
led_flange_t = 1.0;  // the flange sits against the lid's inner face
led_leg_room = 8;    // room below the lid for the legs, bent and wired
led_spacing = 8;     // centre distance of the two LEDs

// --- USB-C cable ---
usb_plug_w  = 12.5;  // plug overmould
usb_plug_h  = 7.0;
usb_plug_r  = 2.0;   // overmould corner radius
usb_plug_l  = 26;    // overmould + strain relief, from the receptacle mouth; the plug stays inside the box
usb_clear   = 0.5;
usb_cable_d = 4.5;   // the cable leaves through a slot in the bottom wall

// --- Enclosure ---
wall          = 2.0;
floor_t       = 3.0;   // thicker floor for the countersunk wall screw
lid_t         = 2.0;
corner_r      = 3;
pcb_clear     = 0.5;   // gap between PCB edges and walls
nm_side_clear = 1.0;   // left gap: keeps the lid skirt clear of the NodeMCU's header pins
top_gap       = 1.0;   // gap between the tallest part and the lid
fit           = 0.2;   // clearance per side for lid skirt and tongues
pillar_d      = 5;     // NodeMCU support pillars (flared to pillar_d + 2 at the floor)
fpc_gap       = 2.6;   // NodeMCU edge to FPC-4P edge (keeps the outer peg where v2 had it)
fpc_right_clear = 0.9; // FPC-4P edge to the right wall (keeps the v2 width, so the tested lid fit stays)
fpc_standoff  = 3.5;   // FPC-4P underside above the floor (minimum; raised further to clear the DHT20's plugs)
fpc_plug_clear = 2.8;  // flat FPC-4P plugs pass this far above the DHT20's plugs (v1 collided; v2 at 0.8 was still 2 mm too low)
fpc_top_clear = 3;     // FPC-4P connector end to the top wall (room for the cable to bend up)
dht_clear     = 1.0;   // DHT20 PCB to the chamber walls
dht_standoff  = 4;     // DHT20 underside above the floor (solder joints below it)
div_t         = 2;     // sensor chamber walls

// --- Lid snap fit ---
skirt_h     = 4;     // skirt inside the side walls
skirt_t     = 1.2;
snap_depth  = 0.5;   // ridge height on the skirt; engages snap_depth - fit into the wall groove
snap_len    = 20;
hold_gap    = 0.2;   // gap between the lid's hold-down posts and the boards
hold_d      = 3.5;   // hold-down post diameter
pry_notch_w = 10;    // notch in the top wall's rim to lever the lid off
pry_notch_h = 1.5;

// --- Wall mounting: one countersunk screw, or double-sided foam tape on the flat back ---
screw_hole   = true;
screw_d      = 4;    // 4 mm countersunk wood screw (e.g. 4 x 30 with a 6 mm wall plug)
screw_head_d = 8;
screw_clear  = 0.5;

// --- Ventilation ---
lid_vent_n     = 4;   // slots in the lid over the ESP32 module (heat source)
lid_vent_l     = 16;
lid_vent_w     = 2;
lid_vent_pitch = 6;
side_vent_n     = 3;  // slots in the side walls of the main compartment
side_vent_w     = 2;
side_vent_l     = 12;
side_vent_pitch = 4.5;
ch_vent_n_side  = 4;  // sensor chamber: slots in the right wall
ch_vent_n_lid   = 3;  // sensor chamber: slots in the bottom wall and in the lid
ch_vent_w       = 2;
ch_vent_l       = 16;
ch_vent_pitch   = 4.5;

// --- BOOT / EN access ---
button_holes  = true;  // holes in the lid for a paperclip
button_hole_d = 4.0;

// ---------------- Derived values ----------------
dupont_below_pcb = header_spacer_h + dupont_housing_l;

// X
nm_x0  = wall + nm_side_clear;                     // NodeMCU PCB left edge
nm_xc  = nm_x0 + nm_w / 2;
fpc_x0 = nm_x0 + nm_w + fpc_gap;                   // FPC-4P PCB left edge
fpc_xc = fpc_x0 + fpc_w / 2;
out_w  = max(fpc_x0 + fpc_w + fpc_right_clear, nm_xc + usb_plug_w / 2 + usb_clear + 1 + div_t + dht_w + 2 * dht_clear) + wall;
ch_x1  = out_w - wall;                             // sensor chamber, inner right
ch_x0  = ch_x1 - dht_w - 2 * dht_clear;            // sensor chamber, inner left
ch_xc  = (ch_x0 + ch_x1) / 2;

// Y
dht_y0 = wall + dht_clear;                         // DHT20 far (sensor) end
dht_y1 = dht_y0 + dht_l;                           // DHT20 header end
div_y0 = dht_y1 + 0.5;                             // chamber top wall
div_y1 = div_y0 + div_t;
dht_plug_y1 = dht_y1 + dht_hdr_reach + dupont_housing_l;  // end of the DHT20's Dupont housings
nm_y0  = wall + usb_plug_l + nm_usb_overhang;      // NodeMCU PCB bottom (USB) edge
inner_top = max(nm_y0 + nm_l + pcb_clear,
                dht_plug_y1 + wire_bend + fpc_l + fpc_top_clear);
out_l  = inner_top + wall;
fpc_y1 = inner_top - fpc_top_clear;                // FPC-4P connector end
fpc_y0 = fpc_y1 - fpc_l;

// Z
pcb_z   = floor_t + dupont_below_pcb + wire_bend;  // NodeMCU underside
nm_top  = pcb_z + nm_t;
usb_z   = nm_top + nm_usb_axis_h;
usb_cut_h = usb_plug_h + 2 * usb_clear;
usb_slot_w = usb_cable_d + 2 * usb_clear;
dht_z   = floor_t + dht_standoff;                  // DHT20 underside
dht_top = dht_z + dht_t;
dht_hdr_z = dht_top + dht_hdr_axis_h;
// FPC-4P underside: high enough that its flat-lying plugs pass over the DHT20's plugs
fpc_z   = max(floor_t + fpc_standoff,
              fpc_hdr_flat ? dht_hdr_z + dupont_w + fpc_plug_clear - fpc_t - fpc_plug_axis_h : 0);
fpc_top = fpc_z + fpc_t;
fpc_plug_z = fpc_top + (fpc_hdr_flat ? fpc_plug_axis_h : header_spacer_h);  // flat: plug axis; upright: plug start

// rim = top of the base walls = inner face of the lid
rim = max(nm_top + nm_comp_h + top_gap,
          usb_z + usb_cut_h / 2 + 0.6,
          fpc_hdr_flat ? fpc_top + max(fpc_conn_h, fpc_peg_poke) + top_gap + 2
                       : fpc_top + header_spacer_h + dupont_housing_l + wire_bend,
          dht_hdr_z + dupont_w / 2 + led_leg_room);   // LEDs above the DHT20's plugs
out_h = rim + lid_t;

// NodeMCU header pin positions (pin 1 = antenna end / top)
function nm_pin_y(k) = nm_y0 + nm_l / 2 + (nm_pins - 1) / 2 * nm_pitch - (k - 1) * nm_pitch;
nm_left_x  = nm_xc - nm_row_spacing / 2;
nm_right_x = nm_xc + nm_row_spacing / 2;
function nm_pin(side, k) = [side < 0 ? nm_left_x : nm_right_x, nm_pin_y(k), pcb_z - dupont_below_pcb];

// mounting points
dht_hole = [ch_xc, dht_y1 - dht_hole_from_hdr];
fpc_holes = [for (sx = [-1, 1]) [fpc_xc + sx * fpc_hole_spacing / 2, fpc_y1 - fpc_hole_from_con]];
fpc_hdr  = [fpc_xc, fpc_y1 - fpc_hdr_from_con];
dht_pillar_d = dht_hole_d + 2.4;
fpc_pillar_d = fpc_hole_d + 2.4;
fpc_hold_d   = fpc_peg_d + 0.6 + 2 * 1.0;          // FPC-4P hold-down rings: 1 mm wall around the peg recess
skirt_x_right = out_w - wall - fit - skirt_t;     // inner face of the right skirt
// LED pair over the sensor chamber, shifted left if the right flange would hit the right skirt
led_xc = min(ch_xc, skirt_x_right - 0.5 - led_spacing / 2 - led_flange_d / 2);
leds = [for (sx = [-1, 1]) [led_xc + sx * led_spacing / 2, div_y1 + 6]];

// wire destinations (pin position at the start of the housing)
dests = [[ch_xc, dht_y1 + dht_hdr_reach, dht_hdr_z],          // 0: DHT20 header
         [fpc_hdr[0], fpc_hdr[1], fpc_plug_z],                // 1: FPC-4P header
         [leds[0][0], leds[0][1], rim - led_leg_room]];       // 2: LED legs
// wires (see the esphome-configs README): [NodeMCU side (-1 left / 1 right), header position, destination]
wires = [[-1, 1, 0], [1, 1, 0], [1, 3, 0], [1, 6, 0],     // DHT20 indoor
         [-1, 11, 1], [1, 7, 1], [1, 8, 1], [1, 9, 1],    // FPC-4P adapter 1
         [-1, 9, 2], [-1, 10, 2]];                        // LEDs
// conservative wire length: both housings + two bends + straight line between the pin ends
function wire_len(w) = 2 * dupont_housing_l + 2 * wire_bend + norm(nm_pin(w[0], w[1]) - dests[w[2]]);
longest_wire = max([for (w = wires) wire_len(w)]);

nm_pillar_dx = 4;   // pillars 2 mm in from v2 (6), more room to route and bend the wires along the walls and pin rows
nm_pillars = [for (sx = [-1, 1], y = [nm_y0 + 9, nm_y0 + nm_l - 4]) [nm_xc + sx * nm_pillar_dx, y]];
module_yc = nm_y0 + nm_l - nm_module_ant - (nm_module_l - nm_module_ant) / 2; // shield centre
screw_pos = [nm_xc, nm_y0 + nm_l / 2 + 2];
side_vent_y = [nm_y0 + 8, inner_top - 12];
side_vent_z = (floor_t + pcb_z) / 2;
ch_vent_z   = floor_t + 1 + ch_vent_l / 2;
ch_vent_yc  = (wall + div_y0) / 2;
dht_notch_w = 4 * dupont_w + 1;
dht_notch_z = dht_top - 0.3;
dht_tongue_z = dht_hdr_z + dupont_w / 2 + 0.5;    // the lid tongue ends just above the housings
// lid vents over the chamber stop short of the DHT20 hold-down post
ch_lid_vent_y0 = wall + 2;
ch_lid_vent_y1 = dht_hole[1] - hold_d / 2 - 2;

// ---------------- Checks ----------------
assert(nm_pillar_dx + pillar_d / 2 < nm_row_spacing / 2 - dupont_w / 2 - 0.5,
       "NodeMCU pillars collide with the Dupont housings");
assert(wall + fit + skirt_t < nm_left_x - 0.32 - 0.3, "Lid skirt hits the NodeMCU's left header pins");
assert(ch_x0 - div_t > nm_xc + usb_plug_w / 2 + usb_clear, "Sensor chamber wall hits the USB-C plug");
assert(nm_right_x + dupont_w / 2 < fpc_holes[0][0] - fpc_pillar_d / 2 - 1 - 0.5,
       "FPC-4P pillars collide with the NodeMCU's right Dupont housings");
assert(fpc_y0 > dht_plug_y1 + wire_bend - 0.01, "FPC-4P overlaps the DHT20's Dupont plugs");
assert(!fpc_hdr_flat || fpc_plug_z - dupont_w / 2 >= dht_hdr_z + dupont_w / 2 + fpc_plug_clear - 0.01,
       "FPC-4P's flat plugs run into the DHT20's plugs");
assert(dht_hole[1] - dht_pillar_d / 2 > dht_y0 + 2, "DHT20 pillar runs into its far-end pad");
assert(rim - skirt_h > dht_top + dht_body[2], "Lid skirt hits the DHT20 sensor body");
assert(usb_z - usb_slot_w / 2 > floor_t + 2, "USB cable slot reaches into the floor");
assert(ch_vent_z + ch_vent_l / 2 < rim - skirt_h - 1, "Sensor chamber vents run into the lid skirt");
assert(ch_lid_vent_y1 - ch_lid_vent_y0 > ch_vent_w + 2, "No room for lid vents over the sensor chamber");
assert(led_spacing > led_flange_d + 1, "LED flanges overlap");
assert(leds[0][1] - led_flange_d / 2 > div_y1 + 1, "LED flanges run into the chamber's top wall");
for (p = fpc_holes) assert(norm(p - leds[0]) > led_flange_d / 2 + fpc_hold_d / 2 + 0.5 && norm(p - leds[1]) > led_flange_d / 2 + fpc_hold_d / 2 + 0.5,
       "LED flanges hit an FPC-4P hold-down post");
assert(longest_wire <= jumper_len,
       str("Longest wire needs about ", longest_wire, " mm but the jumpers are ", jumper_len, " mm"));
for (p = nm_pillars)
    assert(norm(p - screw_pos) > (screw_head_d + 2 + pillar_d + 2) / 2,
           "Wall screw too close to a board pillar (no screwdriver access)");

echo(str("Outer size: ", out_w, " x ", out_l, " x ", out_h, " mm (W x H on the wall x depth)"));
echo(str("Sensor chamber (inside): ", ch_x1 - ch_x0, " x ", div_y0 - wall, " mm, below the ESP32"));
echo(str("Longest jumper path (estimate): ", longest_wire, " mm of ", jumper_len, " mm; slack ",
         jumper_len - longest_wire, " mm"));

// ---------------- Base ----------------

module wall_vents(x, ys, n, l, w, pitch, z) {   // slots along Z in a side wall (YZ plane) at x
    for (y = ys)
        translate([x, y, z]) rotate([0, 90, 0])
            rotate([0, 0, 90]) vent_slots(n, l, w, pitch, wall + 0.2);
}

module peg(d, t, top = -0.6) {   // straight locating peg, chamfered tip, ends `top` above the PCB top
    cylinder(d = d, h = t + top);
    translate([0, 0, t + top - 0.01]) cylinder(d1 = d, d2 = d - 0.6, h = 0.4);
}

module base() {
    difference() {
        union() {
            difference() {
                rounded_box([out_w, out_l, rim], corner_r);
                translate([wall, wall, floor_t])
                    rounded_box([out_w - 2 * wall, out_l - 2 * wall, rim], max(0.5, corner_r - wall));
            }
            // sensor chamber: left wall and top wall
            translate([ch_x0 - div_t, wall - 0.01, 0]) cube([div_t, div_y1 - wall, rim]);
            translate([ch_x0 - div_t, div_y0, 0]) cube([ch_x1 - ch_x0 + div_t + 0.01, div_t, rim]);
            // NodeMCU pillars
            for (p = nm_pillars) translate([p[0], p[1], 0])
                cylinder(d1 = pillar_d + 2, d2 = pillar_d, h = pcb_z);
            // FPC-4P pillars with pegs
            for (p = fpc_holes) translate([p[0], p[1], 0]) {
                cylinder(d1 = fpc_pillar_d + 2, d2 = fpc_pillar_d, h = fpc_z);
                translate([0, 0, fpc_z - 0.01]) peg(fpc_peg_d, fpc_t, fpc_peg_poke - 0.4);
            }
            // DHT20 pillar with peg, and a pad under its far end
            translate([dht_hole[0], dht_hole[1], 0]) {
                cylinder(d1 = dht_pillar_d + 2, d2 = dht_pillar_d, h = dht_z);
                translate([0, 0, dht_z - 0.01]) peg(dht_peg_d, dht_t);
            }
            translate([ch_xc - 4, dht_y0, 0]) cube([8, 3, dht_z]);
        }

        // wall screw, head inside (or leave it unused and tape the flat back)
        if (screw_hole) translate([screw_pos[0], screw_pos[1], 0])
            countersunk_hole(floor_t, screw_d + screw_clear, screw_head_d);

        // USB cable slot in the bottom wall, open towards the lid
        translate([nm_xc, -0.1, 0]) rotate([-90, 0, 0])
            linear_extrude(height = wall + 0.2) hull() {
                translate([0, -usb_z]) circle(d = usb_slot_w);
                translate([-usb_slot_w / 2, -rim - 1]) square([usb_slot_w, 0.01]);
            }

        // notch in the chamber's top wall for the DHT20's Dupont plugs, open towards the lid
        translate([ch_xc - dht_notch_w / 2, div_y0 - 0.1, dht_notch_z])
            cube([dht_notch_w, div_t + 0.2, rim]);
        // room for the right lid skirt where it passes the chamber's top wall
        translate([skirt_x_right - fit, div_y0 - 0.1, rim - skirt_h - fit])
            cube([out_w, div_t + 0.2, rim]);

        // flat cable notch in the top wall's rim
        translate([fpc_xc - ffc_notch_w / 2, out_l - wall - 0.1, rim - ffc_notch_h])
            cube([ffc_notch_w, wall + 0.2, ffc_notch_h + 0.1]);

        // snap grooves for the lid ridges
        translate([wall, out_l / 2, rim - skirt_h / 2]) rotate([0, 0, 90]) snap_ridge(snap_len + 2, snap_depth);
        translate([out_w - wall, out_l / 2, rim - skirt_h / 2]) rotate([0, 0, -90]) snap_ridge(snap_len + 2, snap_depth);

        // pry notch in the top wall's rim, above the NodeMCU
        translate([nm_xc - pry_notch_w / 2, out_l - wall - 0.1, rim - pry_notch_h])
            cube([pry_notch_w, wall + 0.2, pry_notch_h + 0.1]);

        // main compartment: low and high slots in the left wall, high slots in the right wall
        wall_vents(-0.1, side_vent_y, side_vent_n, side_vent_l, side_vent_w, side_vent_pitch, side_vent_z);
        wall_vents(out_w - wall - 0.1, [side_vent_y[1]], side_vent_n, side_vent_l, side_vent_w, side_vent_pitch, side_vent_z);

        // sensor chamber: slots in the right wall and the bottom wall
        wall_vents(out_w - wall - 0.1, [ch_vent_yc], ch_vent_n_side, ch_vent_l, ch_vent_w, ch_vent_pitch, ch_vent_z);
        translate([ch_xc, wall + 0.1, ch_vent_z]) rotate([90, 0, 0])
            vent_slots(ch_vent_n_lid, ch_vent_l, ch_vent_w, ch_vent_pitch, wall + 0.2);
    }
}

// ---------------- Lid (assembled position: plate at z = rim .. rim + lid_t) ----------------

// End skirts along the top and bottom walls, following the inner corners: without them the lid
// slid about 3 mm up and down (the side skirts stop corner_r short of the end walls).
// Gaps where something reaches up to the rim: the USB-C plug at the bottom, the pry notch and
// the flat cable at the top.
end_band = wall + fit + corner_r + 0.5;            // reaches past the side skirts' ends
end_skirt_bottom_x = [[0, nm_xc - usb_plug_w / 2 - usb_clear - 0.5],
                      [ch_x0 + fit, out_w]];
end_skirt_top_x    = [[0, nm_xc - pry_notch_w / 2 - 0.5],
                      [nm_xc + pry_notch_w / 2 + 0.5, fpc_xc - ffc_notch_w / 2 - 1],
                      [fpc_xc + ffc_notch_w / 2 + 1, out_w]];

module inner_outline(inset) {
    r_in = corner_r - wall;
    translate([wall, wall]) offset(delta = -inset) offset(r = r_in) offset(delta = -r_in)
        square([out_w - 2 * wall, out_l - 2 * wall]);
}

module end_skirts() {
    intersection() {
        translate([0, 0, rim - skirt_h]) linear_extrude(height = skirt_h + 0.01) difference() {
            inner_outline(fit);
            inner_outline(fit + skirt_t);
        }
        union() {
            for (r = end_skirt_bottom_x) translate([r[0], -1, rim - skirt_h - 1])
                cube([r[1] - r[0], end_band + 1, skirt_h + 2]);
            for (r = end_skirt_top_x) translate([r[0], out_l - end_band, rim - skirt_h - 1])
                cube([r[1] - r[0], end_band + 1, skirt_h + 2]);
        }
    }
}

module lid() {
    difference() {
        union() {
            translate([0, 0, rim]) rounded_box([out_w, out_l, lid_t], corner_r);
            // skirts inside the side walls, with snap ridges
            for (x = [wall + fit, skirt_x_right])
                translate([x, wall + fit + corner_r, rim - skirt_h])
                    cube([skirt_t, out_l - 2 * (wall + fit + corner_r), skirt_h + 0.01]);
            end_skirts();
            translate([wall + fit, out_l / 2, rim - skirt_h / 2]) rotate([0, 0, 90]) snap_ridge(snap_len, snap_depth);
            translate([out_w - wall - fit, out_l / 2, rim - skirt_h / 2]) rotate([0, 0, -90]) snap_ridge(snap_len, snap_depth);

            // tongues: USB cable slot (down to the cable) and DHT20 plug notch (down to the housings)
            if (rim - (usb_z + usb_slot_w / 2) > 0.4)
                translate([nm_xc - usb_slot_w / 2 + fit, 0, usb_z + usb_slot_w / 2])
                    cube([usb_slot_w - 2 * fit, wall, rim - usb_z - usb_slot_w / 2 + 0.01]);
            translate([ch_xc - dht_notch_w / 2 + fit, div_y0, dht_tongue_z])
                cube([dht_notch_w - 2 * fit, div_t, rim - dht_tongue_z + 0.01]);

            // hold-down posts: ESP32 module shield, DHT20 hole ring, FPC-4P hole rings
            translate([nm_xc, module_yc, nm_top + nm_module_h + hold_gap])
                cylinder(d = hold_d, h = rim - nm_top - nm_module_h - hold_gap + 0.01);
            translate([dht_hole[0], dht_hole[1], dht_top + hold_gap])
                cylinder(d = hold_d, h = rim - dht_top - hold_gap + 0.01);
            for (p = fpc_holes) translate([p[0], p[1], fpc_top + hold_gap])
                cylinder(d = fpc_hold_d, h = rim - fpc_top - hold_gap + 0.01);
        }

        // vents: over the ESP32 module, and over the sensor chamber
        translate([nm_xc, module_yc, rim - 0.1])
            vent_slots(lid_vent_n, lid_vent_l, lid_vent_w, lid_vent_pitch, lid_t + 0.2);
        translate([ch_xc, (ch_lid_vent_y0 + ch_lid_vent_y1) / 2, rim - 0.1])
            vent_slots(ch_vent_n_lid, ch_lid_vent_y1 - ch_lid_vent_y0, ch_vent_w, ch_vent_pitch, lid_t + 0.2);

        // recesses in the FPC-4P hold-down posts for the peg tips
        for (p = fpc_holes) translate([p[0], p[1], fpc_top + hold_gap - 0.1])
            cylinder(d = fpc_peg_d + 0.6, h = fpc_peg_poke + 0.5);

        // LED holes (press fit from inside)
        for (p = leds) translate([p[0], p[1], rim - 0.1]) cylinder(d = led_d + led_fit, h = lid_t + 0.2);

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

module dht_dummy() {
    color("#1a1a1a") difference() {
        translate([ch_xc - dht_w / 2, dht_y0, dht_z]) cube([dht_w, dht_l, dht_t]);
        translate([dht_hole[0], dht_hole[1], dht_z - 1]) cylinder(d = dht_hole_d, h = 4);
    }
    color("#111") translate([ch_xc - dht_body[0] / 2, dht_y0 + dht_body_gap, dht_top]) cube([dht_body[0], dht_body[1], dht_body[2]]);
    for (i = [0 : 3]) {
        x = ch_xc + (i - 1.5) * 2.54;
        color("#111") translate([x - 1.27, dht_y1 - 2.54, dht_top]) cube([2.54, 2.54, 2.54]);
        color("#444") translate([x - 1.27, dht_y1 + dht_hdr_reach, dht_hdr_z - 1.27]) cube([2.54, dupont_housing_l, 2.54]);
    }
}

module fpc_dummy() {
    color("SeaGreen") difference() {
        translate([fpc_x0, fpc_y0, fpc_z]) cube([fpc_w, fpc_l, fpc_t]);
        for (p = fpc_holes) translate([p[0], p[1], fpc_z - 1]) cylinder(d = fpc_hole_d, h = 4);
    }
    color("Beige") translate([fpc_xc - 4, fpc_y1 - 4, fpc_top]) cube([8, 4, fpc_conn_h]);
    if (fpc_hdr_flat)   // pins bent flat, plugs lying along the PCB towards the sensor chamber
        for (dx = [-1.27, 1.27])
            color("#444") translate([fpc_hdr[0] + dx - 1.27, fpc_hdr[1] - dupont_housing_l, fpc_plug_z - 1.27])
                cube([2.54, dupont_housing_l, 2.54]);
    else
        for (dx = [-1.27, 1.27], dy = [-1.27, 1.27]) {
            color("#111") translate([fpc_hdr[0] + dx - 1.27, fpc_hdr[1] + dy - 1.27, fpc_top]) cube([2.54, 2.54, header_spacer_h]);
            color("#444") translate([fpc_hdr[0] + dx - 1.27, fpc_hdr[1] + dy - 1.27, fpc_plug_z]) cube([2.54, 2.54, dupont_housing_l]);
        }
}

module ffc_dummy() {
    color("Orange") {
        translate([fpc_xc - ffc_w / 2, fpc_y1 - 1, fpc_top + 1]) cube([ffc_w, inner_top - fpc_y1 + 0.5, 0.2]);
        translate([fpc_xc - ffc_w / 2, inner_top - 0.5, fpc_top + 1]) cube([ffc_w, 0.2, rim - fpc_top - 1]);
        translate([fpc_xc - ffc_w / 2, inner_top - 0.5, rim - 0.3]) cube([ffc_w, wall + 20, 0.2]);
    }
}

module wiring_dummy() {
    for (w = wires) {
        a = nm_pin(w[0], w[1]);
        b = dests[w[2]];
        color("#444") translate([a[0] - 1.27, a[1] - 1.27, a[2]]) cube([2.54, 2.54, dupont_housing_l]);
        color(w[2] == 0 ? "Gold" : w[2] == 1 ? "DodgerBlue" : "OrangeRed")
            hull() for (p = [a - [0, 0, wire_bend / 2], b]) translate(p) sphere(d = 1.4, $fn = 8);
    }
}

module usb_plug_dummy() {
    color("DimGray") translate([nm_xc, nm_y0 - nm_usb_overhang, usb_z]) rotate([90, 0, 0]) {
        linear_extrude(height = usb_plug_l) offset(r = usb_plug_r) offset(delta = -usb_plug_r) square([usb_plug_w, usb_plug_h], center = true);
        cylinder(d = usb_cable_d, h = usb_plug_l + wall + 20);
    }
}

module led_dummies() {
    for (p = leds) translate([p[0], p[1], rim - led_flange_t]) {
        color(p[0] < ch_xc ? "LimeGreen" : "Red", 0.8) {
            cylinder(d = led_flange_d, h = led_flange_t);
            cylinder(d = led_d, h = led_body_l - led_d / 2);
            translate([0, 0, led_body_l - led_d / 2]) sphere(d = led_d);
        }
        color("Silver") for (dx = [-1.27, 1.27]) translate([dx, 0, -6]) cylinder(d = 0.5, h = 6, $fn = 6);
    }
}

module assembly() {
    color("WhiteSmoke") base();
    nodemcu_dummy();
    dht_dummy();
    fpc_dummy();
    ffc_dummy();
    wiring_dummy();
    usb_plug_dummy();
    translate([0, 0, explode]) {
        color("LightSteelBlue", 0.85) lid();
        led_dummies();
    }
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
