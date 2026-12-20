// Coupon C1: which radial clearance gives a sliding, push or press fit.
// One block with holes of diameter nominal + 2 x clearance, and loose pegs of the
// nominal diameter printed standing. Try every peg in every hole and record the
// fit class (none / press / push / slide / loose). See ../method.md, test C1.
include <lib.scad>

version = "C1-v1";
nominal = 8;                                   // peg diameter
clearances = [0, 0.05, 0.1, 0.15, 0.2, 0.3, 0.4, 0.5];  // radial clearance per side
depth = 10;
pitch = 16;
peg_count = 3;                                 // pegs per print, for replicates

module block() {
  difference() {
    translate([-pitch / 2, -10, 0]) cube([pitch * len(clearances), 26, depth]);
    for (i = [0 : len(clearances) - 1])
      translate([i * pitch, 6, -1]) cylinder(d = nominal + 2 * clearances[i], h = depth + 2);
    for (i = [0 : len(clearances) - 1])
      translate([i * pitch, -5, 0]) code_label(mm1(clearances[i]), depth, 2.8);
  }
}

module peg() {
  cylinder(d = nominal, h = depth + 6);
  // Grip disc so the peg can be pulled out; not part of the measured length.
  cylinder(d = nominal + 6, h = 2);
}

block();
for (k = [0 : peg_count - 1]) translate([k * (nominal + 10), 32, 0]) peg();
translate([pitch * (len(clearances) - 1) / 2, 14, 0]) code_label(version, depth, 2.4);
