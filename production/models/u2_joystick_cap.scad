// Custom-48 v3.1 — Alps SKRHABE010 Low-Profile Ergonomic Joystick Cap
// Installed height above PCB: 13.50 mm rim / 12.30 mm dish center (~2.0-4.0mm below adjacent MX keycaps)
// Outer diameter: 12.0 mm (3.93-4.05 mm clear at rest, 2.93-3.05 mm clear at full tilt)
// Print upside-down or upright with 0.12mm layer height (SLA resin or 0.4mm FDM)

$fn = 96;
cap_d       = 12.0;   // Outer thumb dish diameter (mm)
neck_d      = 5.2;    // Lower neck diameter clearing 11.5x11.5mm plate cutout
cap_h       = 10.3;   // Cap body height (bottom sits 3.2mm above PCB -> total installed height 13.5mm)
socket_w    = 2.10;   // Square socket width for 1.95mm SKRHABE010 shaft (+0.15mm print clearance; tweak +-0.05mm if needed)
socket_r    = 0.50;   // Rounded corner radius matching SKRHABE010 R0.5
socket_d    = 2.20;   // Socket depth (shaft fitting length is 1.7mm max)

module rounded_sq(w, r, h) {
    linear_extrude(height = h)
        offset(r = r) offset(delta = -r)
            square([w, w], center = true);
}

difference() {
    union() {
        cylinder(d = neck_d, h = 3.5);
        translate([0, 0, 3.4])
            cylinder(d1 = neck_d, d2 = cap_d, h = 4.7);
        translate([0, 0, 8.1])
            cylinder(d = cap_d, h = cap_h - 8.1);
    }
    // Concave thumb dish (dips 1.2mm to 12.3mm installed height)
    translate([0, 0, cap_h + 9.3])
        sphere(r = 10.5);
    // Alps SKRHABE010 45-deg diamond socket + lead-in chamfer
    rotate([0, 0, 45]) {
        translate([0, 0, -0.05])
            rounded_sq(socket_w, socket_r, socket_d + 0.05);
        translate([0, 0, -0.05])
            cylinder(d1 = socket_w * 1.35, d2 = socket_w * 0.95, h = 0.40);
    }
}
