// Planter Inner Box with Drainage & Increased Corner Rounding
// Outer Footprint: ~69mm x 69mm x 90mm (0.5mm clearance offset for easy fit)

$fn = 48; // Smoothness setting

// --- Core Parameters ---
outer_w  = 69;   // Reduced by 1mm total (69mm) for fit clearance
outer_d  = 69;   // Reduced by 1mm total (69mm) for fit clearance
total_h  = 90;
wall     = 2.0;  // Wall thickness
corner_r = 8.0;  // Increased upper corner radius (more rounded corners)
bottom_r = 4.0;  // Slightly increased bottom rounding

// Grip Parameters
grip_w      = 20;  // Length along the rim edge
grip_inward = 2.0; // Extends 2mm inward into the opening

// Drainage Hole Parameters
hole_r       = 1.25; // 2.5mm diameter holes
hole_spacing = 10;   // Distance between hole centers

// Calculates inner radii to maintain uniform wall thickness
in_corner_r = max(0.1, corner_r - wall);
in_bottom_r = max(0.1, bottom_r - wall);

difference() {
    union() {
        // 1. Main Hollow Box
        difference() {
            // Outer Solid Body
            rounded_box_3d(outer_w, outer_d, total_h, corner_r, bottom_r);

            // Inner Cavity (Subtracted)
            translate([0, 0, wall])
                rounded_box_3d(outer_w - (2 * wall), outer_d - (2 * wall), total_h, in_corner_r, in_bottom_r);
        }

        // 2. Chamfered 45° Support-Free Grips
        // Side 1 Grip
        translate([0, (outer_d/2) - wall, total_h])
            rotate([0, 0, 0])
            chamfered_grip(grip_w, grip_inward);

        // Side 2 Grip (Opposite side)
        translate([0, -(outer_d/2) + wall, total_h])
            rotate([0, 0, 180])
            chamfered_grip(grip_w, grip_inward);
    }

    // 3. Grid of Drainage Holes in the Bottom Floor
    // Punches holes cleanly through the 2mm floor
    for (x = [-15 : hole_spacing : 15]) {
        for (y = [-15 : hole_spacing : 15]) {
            translate([x, y, -1])
                cylinder(r = hole_r, h = wall + 2, $fn = 24);
        }
    }
}

// Custom Module: Creates an inward grip with a 45° printable slope underneath
module chamfered_grip(w, inward) {
    h = inward; 
    translate([-w/2, 0, -h])
    rotate([90, 0, 90])
    linear_extrude(height = w) {
        polygon(points = [
            [0, 0],          
            [-inward, h],    
            [0, h]           
        ]);
    }
}

// Module to create a box with rounded vertical AND bottom edges
module rounded_box_3d(w, d, h, cr, br) {
    hull() {
        // 4 Bottom sphere corners
        translate([-w/2 + cr, -d/2 + cr, br]) sphere(r=br);
        translate([ w/2 - cr, -d/2 + cr, br]) sphere(r=br);
        translate([-w/2 + cr,  d/2 - cr, br]) sphere(r=br);
        translate([ w/2 - cr,  d/2 - cr, br]) sphere(r=br);

        // 4 Top cylinder corners
        translate([-w/2 + cr, -d/2 + cr, h]) cylinder(r=cr, h=0.1);
        translate([ w/2 - cr, -d/2 + cr, h]) cylinder(r=cr, h=0.1);
        translate([-w/2 + cr,  d/2 - cr, h]) cylinder(r=cr, h=0.1);
        translate([ w/2 - cr,  d/2 - cr, h]) cylinder(r=cr, h=0.1);
    }
}