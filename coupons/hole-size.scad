// Coupon H1: how much printed holes shrink, vertical and horizontal.
// Print flat on the plate. Measure every hole with pin gauges (largest pin that
// enters without force) and record it as measured_mm. See ../method.md, test H1.
include <lib.scad>

version = "H1-v1";
nominals = [2, 3, 4, 5, 6, 8, 10, 12];   // designed hole diameters
pitch = 18;                              // centre distance between holes
plate_t = 6;                             // plate thickness = vertical hole depth
wall_h = 16;                             // height of the wall with horizontal holes

module vertical_plate() {
  difference() {
    translate([-pitch / 2, -12, 0]) cube([pitch * len(nominals), 24, plate_t]);
    for (i = [0 : len(nominals) - 1])
      translate([i * pitch, 3, -1]) cylinder(d = nominals[i], h = plate_t + 2);
    for (i = [0 : len(nominals) - 1])
      translate([i * pitch, -7, 0]) code_label(str(nominals[i]), plate_t, 3);
  }
}

// Horizontal holes in a standing wall: the same nominals, axis parallel to the plate.
module horizontal_wall() {
  translate([0, 20, 0]) difference() {
    translate([-pitch / 2, 0, 0]) cube([pitch * len(nominals), 6, wall_h]);
    for (i = [0 : len(nominals) - 1])
      translate([i * pitch, -1, wall_h / 2]) rotate([-90, 0, 0]) cylinder(d = nominals[i], h = 8);
  }
}

vertical_plate();
horizontal_wall();
translate([pitch * (len(nominals) - 1) / 2, -10, 0]) code_label(version, plate_t, 2.6);
