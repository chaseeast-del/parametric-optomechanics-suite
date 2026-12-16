// Parametric Kinematic Mirror Mount
// Units in mm

// --- Parameters ---
mirror_diameter = 25.4;       // Mirror diameter (e.g. 1" / 25.4mm or 2" / 50.8mm)
mirror_thickness = 6.0;       // Thickness of the mirror
plate_thickness = 8.0;        // Thickness of the plates
spring_hole_dia = 4.0;        // Clearance hole for tension springs
screw_pitch_spacing = 25.0;   // Spacing between the three kinematic adjustment screws (increased to clear mirror)
adjustment_screw_dia = 4.0;  // Standard M4 fine-adjustment thread or screw hole
post_mount_dia = 6.5;         // Base mounting hole (e.g., M6 or 1/4-20) to connect to post
post_socket_depth = 6.0;      // Thickness of material between post and screw head/nut
post_counterbore_len = 8.0;   // Length of the counter-bore slot along Y
nut_flat_to_flat = 7.2;       // M4 hex nut width across flats (with tolerance for snug fit)
nut_thickness = 3.2;          // Thickness of the hex nut


// --- Render options ---
// 1 = Render both side-by-side (for visual check)
// 2 = Render Fixed Plate only (for printing)
// 3 = Render Adjustable Plate only (for printing)
render_mode = 1;

outer_width = mirror_diameter + 12.0;

module fixed_plate() {
    difference() {
        // Main block with rounded corners
        minkowski() {
            translate([-outer_width/2 + 2, -outer_width/2 + 2, 0])
                cube([outer_width - 4, outer_width - 4, plate_thickness - 1]);
            cylinder(r=2, h=1, $fn=32);
        }
        
        // Kinematic Screw 1 (Corner 1)
        translate([-screw_pitch_spacing/2, -screw_pitch_spacing/2, -1])
            cylinder(h = plate_thickness + 2, r = adjustment_screw_dia / 2, $fn = 32);
            
        // Kinematic Screw 2 (Corner 2)
        translate([screw_pitch_spacing/2, -screw_pitch_spacing/2, -1])
            cylinder(h = plate_thickness + 2, r = adjustment_screw_dia / 2, $fn = 32);
            
        // Kinematic Screw 3 (Corner 3 - L-shape)
        translate([-screw_pitch_spacing/2, screw_pitch_spacing/2, -1])
            cylinder(h = plate_thickness + 2, r = adjustment_screw_dia / 2, $fn = 32);
            
        // Tension Spring Hole 1 (Left edge, clears mirror and screws)
        translate([-15.5, 5.8, -1])
            cylinder(h = plate_thickness + 2, r = spring_hole_dia / 2, $fn = 32);
            
        // Groove for Spring 1 pin on back face
        translate([-15.5, 5.8, 0])
            rotate([0, 90, 0])
                cylinder(h = 10, r = 1.0, center = true, $fn = 16);
            
        // Tension Spring Hole 2 (Bottom edge, clears mirror, post mount, and screws)
        translate([5.8, -15.5, -1])
            cylinder(h = plate_thickness + 2, r = spring_hole_dia / 2, $fn = 32);
            
        // Groove for Spring 2 pin on back face
        translate([5.8, -15.5, 0])
            rotate([90, 0, 0])
                cylinder(h = 10, r = 1.0, center = true, $fn = 16);
            
        // Mounting hole to the optical post (bottom edge entry)
        translate([0, -outer_width/2 - 1, plate_thickness/2])
            rotate([-90, 0, 0])
                cylinder(h = post_socket_depth + 1, r = post_mount_dia / 2, $fn = 32);
                
        // Counter-bore for the post screw
        translate([0, -outer_width/2 + post_socket_depth, plate_thickness/2])
            rotate([-90, 0, 0])
                cylinder(h = post_counterbore_len, r = post_mount_dia, $fn = 32);
                
        // Nut pockets for the adjustment screws (hex traps on the front face)
        translate([-screw_pitch_spacing/2, -screw_pitch_spacing/2, plate_thickness - nut_thickness])
            cylinder(h = nut_thickness + 1, r = nut_flat_to_flat / sqrt(3), $fn = 6);

        translate([screw_pitch_spacing/2, -screw_pitch_spacing/2, plate_thickness - nut_thickness])
            cylinder(h = nut_thickness + 1, r = nut_flat_to_flat / sqrt(3), $fn = 6);

        translate([-screw_pitch_spacing/2, screw_pitch_spacing/2, plate_thickness - nut_thickness])
            cylinder(h = nut_thickness + 1, r = nut_flat_to_flat / sqrt(3), $fn = 6);
    }
}

module adjustable_plate() {
    difference() {
        union() {
            // Main plate body
            minkowski() {
                translate([-outer_width/2 + 2, -outer_width/2 + 2, 0])
                    cube([outer_width - 4, outer_width - 4, plate_thickness - 1]);
                cylinder(r=2, h=1, $fn=32);
            }
            
            // Mirror retaining rim/lip
            translate([0, 0, plate_thickness])
                difference() {
                    cylinder(h = mirror_thickness + 1.5, r = (mirror_diameter / 2) + 2.0, $fn = 100);
                    translate([0, 0, -1])
                        cylinder(h = mirror_thickness + 4, r = (mirror_diameter / 2), $fn = 100);
                }
        }
        
        // Mirror aperture (hole in center of plate)
        translate([0, 0, -1])
            cylinder(h = plate_thickness + 2, r = (mirror_diameter / 2) - 1.5, $fn = 100);
            
        // Screw contact point 1: Cone seat (determines x, y, z position)
        translate([-screw_pitch_spacing/2, -screw_pitch_spacing/2, plate_thickness - 2])
            cylinder(h = 3, r1 = 1, r2 = 3, $fn = 32);
            
        // Screw contact point 2: V-Groove (prevents rotation, runs along X towards Corner 1)
        translate([screw_pitch_spacing/2, -screw_pitch_spacing/2, plate_thickness - 2])
            translate([-5, -1.5, 0])
                cube([10, 3, 4]);
                    
        // Screw contact point 3: Flat seat (L-shape)
        translate([-screw_pitch_spacing/2, screw_pitch_spacing/2, plate_thickness - 1])
            cylinder(h = 2, r = 3, $fn = 32);
            
        // Tension Spring Hole 1 (Left edge, clears mirror and screws)
        translate([-15.5, 5.8, -1])
            cylinder(h = plate_thickness + 2, r = spring_hole_dia / 2, $fn = 32);
            
        // Groove for Spring 1 pin on front face
        translate([-15.5, 5.8, plate_thickness])
            rotate([0, 90, 0])
                cylinder(h = 10, r = 1.0, center = true, $fn = 16);

        // Tension Spring Hole 2 (Bottom edge, clears mirror, post mount, and screws)
        translate([5.8, -15.5, -1])
            cylinder(h = plate_thickness + 2, r = spring_hole_dia / 2, $fn = 32);
            
        // Groove for Spring 2 pin on front face
        translate([5.8, -15.5, plate_thickness])
            rotate([90, 0, 0])
                cylinder(h = 10, r = 1.0, center = true, $fn = 16);
    }
}

// --- Main Layout ---
if (render_mode == 1) {
    // Show both side-by-side with spacer
    translate([-outer_width/2 - 5, 0, 0])
        fixed_plate();
    translate([outer_width/2 + 5, 0, 0])
        adjustable_plate();
} else if (render_mode == 2) {
    fixed_plate();
} else if (render_mode == 3) {
    adjustable_plate();
}
