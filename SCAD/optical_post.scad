// Parametric Optical Post
// Units in mm

// --- Parameters ---
post_diameter = 15.7;       // Default: 1/2 inch (12.7mm) or 12mm metric
post_height = 50.0;         // Height of the post (e.g. 25, 50, 75, 100 mm)
hole_diameter = 5.0;        // Mounting hole diameter (e.g., 5mm for M6/1/4-20 self-tapping or clearance)
hole_depth = 12.0;          // Depth of the mounting holes at both ends

module optical_post() {
    difference() {
        // Main cylinder body
        cylinder(h = post_height, r = post_diameter / 2, $fn = 100);
        
        // Threaded hole at bottom end
        translate([0, 0, -1])
            cylinder(h = hole_depth + 1, r = hole_diameter / 2, $fn = 32);
            
        // Threaded hole at top end
        translate([0, 0, post_height - hole_depth])
            cylinder(h = hole_depth + 1, r = hole_diameter / 2, $fn = 32);
    }
}

optical_post();
