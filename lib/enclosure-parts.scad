// Reusable parts for small 3D-printed electronics enclosures.
// Load with:  use <lib/enclosure-parts.scad>
// Units are millimetres. Using this file renders nothing on its own.
// All modules are printable without supports when the cut face points up
// (holes and slots through a plate lying on the bed, slots in walls elongated along Z).

// Box with rounded vertical edges. Origin at the min corner (x, y, z all >= 0).
module rounded_box(size, r) {
    r_ = max(0.01, min(r, size[0] / 2 - 0.01, size[1] / 2 - 0.01));
    hull() for (x = [r_, size[0] - r_], y = [r_, size[1] - r_])
        translate([x, y, 0]) cylinder(r = r_, h = size[2]);
}

// Countersunk screw hole (90 deg head, e.g. wood/chipboard screws) along +Z.
// The plate spans z = 0..t; the screw head sits on the z = t face (the side you
// screw from). sink_extra sinks the head slightly below the surface.
// Subtract it from the plate with difference().
module countersunk_hole(t, shank_d, head_d, sink_extra = 0.3) {
    csk_h = (head_d - shank_d) / 2 + sink_extra;
    assert(csk_h < t, str("countersunk_hole: head needs ", csk_h, " mm but the plate is only ", t, " mm thick"));
    translate([0, 0, -0.01]) cylinder(d = shank_d, h = t + 0.02);
    translate([0, 0, t - csk_h]) cylinder(d1 = shank_d, d2 = head_d + 2 * sink_extra, h = csk_h + 0.01);
}

// n stadium-shaped slots (w wide, l long, long axis along Y), centred on the origin
// and spread along X at `pitch`, cut depth h from z = 0 upwards.
// Rotate it to cut slots into side walls.
module vent_slots(n, l, w, pitch, h) {
    for (i = [0 : n - 1])
        translate([(i - (n - 1) / 2) * pitch, 0, 0])
            hull() for (s = [-1, 1])
                translate([0, s * (l - w) / 2, 0]) cylinder(d = w, h = h);
}

// Triangular snap ridge along X, protruding `depth` towards +Y with 45 deg flanks,
// so it prints without supports on a vertical face. Its base spans z = -depth..depth.
// Use the same module (a bit longer) as the matching groove in the opposite part.
module snap_ridge(len, depth) {
    rotate([90, 0, 90]) linear_extrude(height = len, center = true)
        polygon([[0, -depth], [depth, 0], [0, depth]]);
}
