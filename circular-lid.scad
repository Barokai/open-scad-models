// Parametric Circular Lid / Cap (Optimized for 3D Printing)
// Dimensions in millimeters

$fn = 180; // Resolution

// Main Dimensions
inner_diameter = 125;   // Inner wall diameter
total_height   = 14;    // Overall height

// Wall & Base Thickness
wall_thickness = 1.5;   // Outer wall thickness
base_thickness = 1.5;   // Base plate thickness

// Ridge Parameters
ridge_count    = 3;     // Number of internal ridges
ridge_inset    = 0.5;   // 0.5 - 0.7mm is ideal for printable snap fits
ridge_height   = 1.2;   // Vertical height of the ridge face
ridge_spacing  = 1.5;   // Gap between ridges
top_margin     = 1.0;   // Margin from top rim down to first ridge

// Calculated Values
outer_radius = (inner_diameter / 2) + wall_thickness;
inner_radius = inner_diameter / 2;

module main_shell() {
    difference() {
        cylinder(r = outer_radius, h = total_height);
        translate([0, 0, base_thickness])
            cylinder(r = inner_radius + 0.01, h = total_height);
    }
}

// Single Ridge with 45-degree self-supporting ramps (top & bottom)
module printable_ridge(z_top) {
    z_mid1 = z_top - ridge_inset;
    z_mid2 = z_mid1 - ridge_height;
    z_bot  = z_mid2 - ridge_inset;
    
    translate([0, 0, z_bot])
        rotate_extrude()
        polygon(points=[
            [inner_radius, 0],                                    // Base attachment
            [inner_radius - ridge_inset, ridge_inset],            // 45° overhang (Up/In)
            [inner_radius - ridge_inset, ridge_inset + ridge_height], // Flat vertical face
            [inner_radius, (2 * ridge_inset) + ridge_height]      // 45° slope back to wall
        ]);
}

module lid_final() {
    main_shell();
    
    // Calculate total height needed for ridge group
    ridge_unit_h = (2 * ridge_inset) + ridge_height;
    
    for (i = [0 : ridge_count - 1]) {
        // Calculate top Z coordinate for each ridge
        z_start = total_height - top_margin - (i * (ridge_unit_h + ridge_spacing));
        printable_ridge(z_start);
    }
}

lid_final();