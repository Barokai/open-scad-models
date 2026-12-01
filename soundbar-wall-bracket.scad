// Soundbar Wall Bracket - Sony HT-S350 / SA-S350 bar speaker
// Two identical brackets (the profile is symmetric, so left == right).
// Each bracket: 2 wall screws, padded shelf under the bar, and a rear post
// that carries a 4 mm screw hooking into the bar's rear keyhole.
//
// Coordinates used for the PROFILE (side view of a mounted bracket):
//   u = distance from the wall (mm), v = height above the soundbar's bottom face (mm)
// The model is generated directly in PRINT ORIENTATION: the side profile lies flat
// on the bed (bed X = u, bed Y = v) and the bracket width is the print height (Z).
// Layers therefore run parallel to the arm and the wall plate, never across them.

$fn = 64;

// --- View ---
view = "print";   // "print" = single bracket for STL export, "assembly" = mounted preview with soundbar

// --- Soundbar (Sony SA-S350, spec values) ---
bar_w = 900;      // width (assembly preview only)
bar_h = 60;       // body height WITHOUT feet: the body rests on the shelf (Sony's 64 mm includes ~4 mm feet,
                  // which sit outside the bracket area). All heights below are measured from the body's underside.
bar_d = 88;       // depth

// --- Distance soundbar rear face to wall ---
// Allowed range: wall_gap_min .. wall_gap_max (checked by assert below).
// The minimum is derived further down from what the bracket itself needs (pilot hole for the
// keyhole screw + wall skin) and the space for cables behind the bar. The slider range is only
// a hint for the Customizer.
wall_gap        = 50;   // [25:1:50]
wall_gap_max    = 50;   // original design distance; the arm is not designed/checked for more reach
cable_space     = 5;    // room needed behind the bar for cables (plugs sit in a recess in the bar)
cable_channel_d = 40;   // depth of the wall cable channel behind the bar (assembly preview + warning only)

// Rear keyholes (from Sony manual + measurement)
keyhole_spacing       = 737;  // 2 x 368.5 mm, centre to centre
keyhole_from_top      = 32;   // centre of the large (12 mm) hole, measured from the bar's top edge
keyhole_slot_top      = 20;   // upper end of the narrow slot, measured from the top edge
keyhole_slot_w        = 5;    // width of the narrow slot
peg_margin            = 1.0;  // gap between peg shank and upper end of slot when the bar rests on the shelf
peg_screw_d           = 4;    // screw recommended by Sony (4 mm, > 30 mm long)
peg_screw_len         = 30;   // length of the keyhole screw you will use
peg_protrusion        = 10.5; // head distance from the post face (Sony: 10-11 mm from the wall)
peg_tip_clear         = 2;    // extra pilot depth beyond the screw tip
peg_pilot_d           = 3.3;  // pilot hole for a 4 mm wood/chipboard screw in PETG/ASA
post_back_skin        = 3;    // solid material kept between pilot hole end and the wall face

// --- Bracket body ---
bracket_w     = 30;   // bracket width along the wall (= print height)
plate_t       = 6;    // wall plate thickness (and screw-head seat depth)
below_limit   = 45;   // bracket may reach at most this far below the bar's bottom face
post_above_peg = 6.5; // post material above the peg screw centre
shelf_t       = 8;    // shelf thickness below the bar
shelf_under   = 60;   // [30:1:88] how far the shelf reaches under the bar, from its rear face (used when lip is off)
bar_cog_from_rear = bar_d / 2; // centre of gravity of the bar, measured from its rear face (assumed centred)
cog_margin    = 10;   // shelf should reach at least this far past the centre of gravity
gusset_wall_v = -22;  // where the under-shelf gusset meets the wall plate (keeps lower screw reachable)
gusset_tip_len = 10;  // flat (un-gusseted) length at the front of the shelf
fillet_r      = 4;    // fillet radius on inside corners (arm-to-plate joint)
edge_r        = 1;    // rounding of outside corners

// --- Wall screws (concrete/brick, 5 mm countersunk screw + 6 mm plug) ---
screw_clear   = 5.5;  // shank clearance
screw_head_d  = 10;   // countersunk head diameter (90 deg)
csk_extra     = 0.5;  // countersink slightly deeper so the head sits flush/below
slot_travel   = 3;    // +/- vertical adjustment
upper_screw_v = 20;   // upper screw height above bar bottom (reached through a tunnel in the post)
lower_screw_v = -34;  // lower screw height (below the gusset)
access_d      = 11;   // tunnel / clearance for screw head and screwdriver

// --- Felt / rubber pad recesses ---
pad_depth     = 1.0;
pad_margin    = 2.0;  // un-recessed rim around each pad pocket

// --- Notch for the small knob on the bar's rear face (below each keyhole, 12 mm wide) ---
// Runs across the full bracket width, so it fits whichever side the knob is offset to
// and the same bracket still works left and right. It also covers the height the knob
// passes through while the bar is lowered onto the keyhole screws. Set knob_enabled = false to disable.
knob_enabled     = true;
knob_top_from_top = 46;  // knob top edge, measured from the bar's top edge
knob_bot_from_top = 49;  // knob bottom edge, measured from the bar's top edge
knob_protrusion  = 6.5;  // how far the knob stands out from the rear face
knob_clear       = 1.5;  // clearance around the knob (height and depth)

// --- Optional front lip (off by default, the keyhole screw already retains the bar) ---
lip_enabled   = false;
lip_h         = 6;    // must stay below the keyhole drop (see echo) so the bar can be hung
lip_t         = 4;
lip_clear     = 0.5;  // gap between bar front and lip

// ---------------- Derived values ----------------
// Minimum wall gap: the post must hold the keyhole screw's pilot hole (screw length minus
// protrusion, plus tip clearance) with a solid skin towards the wall, and the cables need room.
// Everything else in the post (countersunk wall screw seat, screwdriver tunnel) fits in less.
peg_pilot_depth = peg_screw_len - peg_protrusion + peg_tip_clear;
wall_gap_min = ceil(max(cable_space, peg_pilot_depth + post_back_skin, plate_t + 10));
post_u      = wall_gap;                                        // post front face = bar rear face
gusset_end_u = post_u + shelf_under - gusset_tip_len;
peg_v       = bar_h - keyhole_slot_top - keyhole_slot_w/2 - peg_margin; // peg screw centre (bar resting)
keyhole_v   = bar_h - keyhole_from_top;                        // large hole centre
keyhole_drop = peg_v - keyhole_v;                              // how far the bar drops after hooking on
post_top    = peg_v + post_above_peg;
plate_bot   = -below_limit;
shelf_end   = lip_enabled ? post_u + bar_d + lip_clear + lip_t : post_u + shelf_under;
bracket_offset = (bar_w - keyhole_spacing) / 2;               // bar end to bracket centre

csk_h = (screw_head_d + csk_extra - screw_clear) / 2;         // 90 deg countersink depth

assert(wall_gap >= wall_gap_min, str("wall_gap ", wall_gap, " is below the minimum of ", wall_gap_min, " mm (keyhole screw pilot hole / cable space)"));
if (wall_gap < cable_channel_d)
    echo(str("WARNING: wall_gap ", wall_gap, " mm is less than the cable channel depth (", cable_channel_d, " mm); the bar will hit the channel"));
assert(wall_gap <= wall_gap_max, str("wall_gap ", wall_gap, " is above the maximum of ", wall_gap_max, " mm"));
assert(post_top < bar_h, "Post would stick out above the soundbar's top edge");
// knob notch: from the knob's resting position up to where it is while the bar is still lifted by keyhole_drop
knob_notch_v0 = bar_h - knob_bot_from_top - knob_clear;
knob_notch_v1 = bar_h - knob_top_from_top + keyhole_drop + knob_clear;
knob_notch_d  = knob_protrusion + knob_clear;
post_pad_bot  = (knob_enabled ? knob_notch_v1 : 0) + pad_margin;
assert(!knob_enabled || knob_notch_v0 >= 0, "Knob notch would cut into the shelf");
assert(!knob_enabled || post_top - pad_margin - post_pad_bot >= 10, "Knob notch leaves too little post face for the bar to rest against");
assert(!knob_enabled || knob_notch_d < wall_gap - plate_t - 5, "Knob notch too deep for this wall gap");
assert(shelf_under <= bar_d,"Shelf would stick out in front of the soundbar (use lip_enabled for a full-depth shelf)");
assert(shelf_under > gusset_tip_len + 10, "Shelf too short for the gusset");
if (!lip_enabled && shelf_under < bar_cog_from_rear + cog_margin)
    echo(str("WARNING: shelf reaches only ", shelf_under, " mm under the bar; centre of gravity is at ", bar_cog_from_rear,
             " mm, so the bar leans on the keyhole screws instead of standing on the shelf"));
assert(!lip_enabled || lip_h < keyhole_drop, "Lip is taller than the keyhole drop; the bar could not be hung");
assert(lower_screw_v - slot_travel - screw_head_d/2 > plate_bot, "Lower screw head too close to plate bottom");
assert(upper_screw_v + slot_travel + access_d/2 < peg_v - peg_pilot_d/2 - 3, "Upper screw tunnel collides with peg hole");

echo(str("Wall gap: ", wall_gap, " mm (allowed ", wall_gap_min, " .. ", wall_gap_max, " mm)"));
echo(str("Peg screw centre: ", peg_v, " mm above bar bottom (", bar_h - peg_v, " mm below top)"));
echo(str("Knob notch: ", knob_notch_v0, " .. ", knob_notch_v1, " mm above bar bottom, ", knob_notch_d, " mm deep (enabled: ", knob_enabled, ")"));
echo(str("Keyhole drop when hanging the bar: ", keyhole_drop, " mm"));
echo(str("Shelf under the bar: ", lip_enabled ? bar_d : shelf_under, " of ", bar_d, " mm (centre of gravity at ", bar_cog_from_rear, " mm)"));
echo(str("Bracket height: ", post_top - plate_bot, " mm, reach from wall: ", shelf_end, " mm, width: ", bracket_w, " mm"));
echo(str("Bracket centre from each bar end: ", bracket_offset, " mm"));

// ---------------- Geometry ----------------

module profile_raw() {
    union() {
        // wall plate (below the shelf)
        translate([0, plate_bot]) square([plate_t, -plate_bot]);
        // post block between wall and bar rear face
        translate([0, -shelf_t]) square([post_u, post_top + shelf_t]);
        // shelf under the bar
        translate([0, -shelf_t]) square([shelf_end, shelf_t]);
        // gusset under the shelf
        polygon([[0, gusset_wall_v], [0, -shelf_t], [gusset_end_u, -shelf_t]]);
        // optional front lip
        if (lip_enabled)
            translate([shelf_end - lip_t, -shelf_t]) square([lip_t, shelf_t + lip_h]);
    }
}

module profile2d() {
    difference() {
        offset(r = edge_r) offset(delta = -edge_r)      // round outside corners
        offset(r = -fillet_r) offset(delta = fillet_r)  // fillet inside corners
            profile_raw();
        // keep the seat for the bar perfectly square (sharp inside corner)
        translate([post_u, 0])
            square([lip_enabled ? bar_d + lip_clear : 500, 500]);
        // notch for the knob on the bar's rear face
        if (knob_enabled)
            translate([post_u - knob_notch_d, knob_notch_v0])
                square([knob_notch_d + 0.01, knob_notch_v1 - knob_notch_v0]);
    }
}

// slot / stadium along v, axis along u (= print X), from u0 to u1
module slot_u(d, travel, v, u0, u1) {
    hull() for (s = [-1, 1])
        translate([u0, v + s * travel, bracket_w / 2])
            rotate([0, 90, 0]) cylinder(d = d, h = u1 - u0);
}

// countersunk, vertically slotted wall screw hole with screwdriver access in front
module wall_screw(v) {
    slot_u(screw_clear, slot_travel, v, -1, plate_t + 0.01);
    hull() for (s = [-1, 1])
        translate([plate_t - csk_h, v + s * slot_travel, bracket_w / 2])
            rotate([0, 90, 0]) cylinder(d1 = screw_clear, d2 = screw_head_d + csk_extra, h = csk_h + 0.01);
    slot_u(access_d, slot_travel, v, plate_t, shelf_end + 10);
}

module bracket() {
    difference() {
        linear_extrude(height = bracket_w) profile2d();

        wall_screw(upper_screw_v);
        wall_screw(lower_screw_v);

        // pilot hole for the 4 mm keyhole screw
        translate([post_u - peg_pilot_depth, peg_v, bracket_w / 2])
            rotate([0, 90, 0]) cylinder(d = peg_pilot_d, h = peg_pilot_depth + 1, $fn = 32);

        // pad recess on the shelf top
        shelf_pad_end = lip_enabled ? post_u + bar_d + lip_clear - pad_margin : shelf_end - pad_margin;
        translate([post_u + pad_margin, -pad_depth, pad_margin])
            cube([shelf_pad_end - post_u - pad_margin, pad_depth + 0.01, bracket_w - 2 * pad_margin]);

        // pad recess on the post face (bar rear face rests here)
        translate([post_u - pad_depth, post_pad_bot, pad_margin])
            cube([pad_depth + 0.01, post_top - pad_margin - post_pad_bot, bracket_w - 2 * pad_margin]);
    }
}

// print coords (X=u, Y=v, Z=width) -> world coords (X=along wall, Y=from wall, Z=height)
module mounted() {
    multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) children();
}

module assembly() {
    for (s = [-1, 1])
        translate([s * keyhole_spacing / 2 - bracket_w / 2, 0, 0])
            mounted() color("SteelBlue") bracket();

    // soundbar
    %translate([-bar_w / 2, wall_gap, 0]) cube([bar_w, bar_d, bar_h]);
    // peg screws
    for (s = [-1, 1])
        color("Silver") translate([s * keyhole_spacing / 2, wall_gap + peg_protrusion - peg_screw_len, peg_v])
            rotate([-90, 0, 0]) { cylinder(d = peg_screw_d, h = peg_screw_len); translate([0, 0, peg_screw_len - 1]) cylinder(d = 8, h = 2.5); }
    // wall, vertical cable channel, horizontal cable channel below, TV above
    %translate([-bar_w / 2 - 100, -5, -60]) cube([bar_w + 200, 5, 180]);
    %translate([-30, 0, -50]) cube([60, cable_channel_d, 160]);
    %translate([-bar_w / 2 - 100, 0, -60]) cube([bar_w + 200, 30, 10]);
    %translate([-bar_w / 2 - 50, 0, 110]) cube([bar_w + 100, 60, 10]);
}

if (view == "assembly") assembly();
else bracket();
