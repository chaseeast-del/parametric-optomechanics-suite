// Parametric Lens Holder
// Units in mm

// --- Parameters ---
lens_diameter = 25.4;        // Default: 1 inch (25.4mm) lens
lens_thickness = 4.0;       // Edge thickness of the lens
clear_aperture = 23.0;      // Outer optical aperture diameter
mount_thickness = 8.0;      // Overall thickness of the mount housing
retaining_lip = 1.2;        // Retaining lip thickness (internal shoulder)
post_mount_dia = 6.2;       // Stem screw hole diameter (e.g. M6 or 1/4-20 mounting screw)
stem_height = 15.0;         // Mounting stem length at the bottom
stem_diameter = 12.7;       // Diameter of the stem (to match standard posts/holders)

outer_diameter = lens_diameter + 8.0; // 4mm walls around the lens

module lens_holder() {
    difference() {
        union() {
            // Main housing ring (oriented vertically)
            rotate([90, 0, 0])
                cylinder(h = mount_thickness, r = outer_diameter / 2, center = true, $fn = 100);
            
            // Mounting stem at bottom
            translate([0, 0, -outer_diameter/2 - stem_height/2 + 0.5])
                cylinder(h = stem_height + 1, r = stem_diameter / 2, center = true, $fn = 64);
        }
        
        // Lens seat / recess (pocket where the lens sits)
        rotate([90, 0, 0])
            translate([0, 0, -mount_thickness/2 - 1])
                cylinder(h = lens_thickness + 1, r = (lens_diameter / 2) + 0.15, $fn = 100);
                
        // Clear aperture hole (hole through which light passes)
        rotate([90, 0, 0])
            translate([0, 0, -mount_thickness])
                cylinder(h = mount_thickness * 2, r = clear_aperture / 2, $fn = 100);
                
        // Post screw mounting hole (extends all the way through the stem)
        translate([0, 0, -outer_diameter/2 - stem_height - 1])
            cylinder(h = stem_height + 4, r = post_mount_dia / 2, $fn = 64);
            
        // Screw counter-sink at the bottom of the stem
        translate([0, 0, -outer_diameter/2 - stem_height - 0.5])
            cylinder(h = 5, r = post_mount_dia * 0.9, $fn = 64);
            
        // Thumbscrew / setscrew locking hole to secure the lens in the seat
        translate([0, 0, outer_diameter/2 - 3])
            rotate([90, 0, 0])
                cylinder(h = mount_thickness + 2, r = 1.5, center = true, $fn = 32); // M3 tap hole
    }
}

lens_holder();
