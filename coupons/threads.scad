// Coupon T1: printed ISO metric threads, tapped pilot holes and heat-set insert holes.
// Part A: printed bolts and nuts M6, M8 and M10 (60-degree profile) with several
// clearances on the nut. Part B: pilot holes for tapping, Part C: holes for
// heat-set inserts at three diameters. Procedure in ../method.md, test T1.
include <lib.scad>

version = "T1-v1";

// Radius of an external ISO thread at axial position t (0..pitch) along one turn.
// Simplified basic profile: flat crest P/8, flat root P/4, straight 60-degree flanks.
function thread_r(t, d, p) =
  let(h = 0.866025 * p, r_maj = d / 2, r_min = d / 2 - 0.625 * h,
      u = t - floor(t / p) * p)
  u < p / 16 ? r_maj :
  u < p / 16 + 5 * p / 16 ? r_maj - (u - p / 16) / (5 * p / 16) * (r_maj - r_min) :
  u < p / 16 + 5 * p / 16 + p / 4 ? r_min :
  u < p / 16 + 10 * p / 16 + p / 4 ? r_min + (u - p / 16 - 5 * p / 16 - p / 4) / (5 * p / 16) * (r_maj - r_min) :
  r_maj;

// Cross-section of a single-start helical thread perpendicular to its axis: the
// radius at angle a equals the axial profile at a / 360 of a pitch. Extruding this
// shape with a full twist per pitch gives the helix exactly.
module thread_section(d, p, grow = 0) {
  polygon([for (a = [0 : 4 : 356]) let(r = thread_r(a / 360 * p, d, p) + grow) [r * cos(a), r * sin(a)]]);
}

module threaded_rod(d, p, len, grow = 0) {
  linear_extrude(height = len, twist = -360 * len / p, slices = ceil(len / p * 24), convexity = 6)
    thread_section(d, p, grow);
}

sizes = [[6, 1.0], [8, 1.25], [10, 1.5]];        // [diameter, ISO coarse pitch]
nut_clearances = [0.1, 0.2, 0.3];                  // radial growth of the internal thread

module bolt(d, p) {
  cylinder(d = d * 1.8, h = 4, $fn = 6);            // hex head
  translate([0, 0, 4]) threaded_rod(d, p, 16);
}

module nut(d, p, c) {
  difference() {
    cylinder(d = d * 1.9, h = 8, $fn = 6);
    translate([0, 0, -0.5]) threaded_rod(d, p, 9, c);
    translate([0, 0, 8 - 0.4]) linear_extrude(0.5) text(mm1(c), size = 2, halign = "center", valign = "center");
  }
}

// Part A
for (i = [0 : len(sizes) - 1]) {
  translate([i * 28, 0, 0]) bolt(sizes[i][0], sizes[i][1]);
  for (j = [0 : len(nut_clearances) - 1])
    translate([i * 28, 22 + j * 20, 0]) nut(sizes[i][0], sizes[i][1], nut_clearances[j]);
}

// Part B: pilot holes for tapping M3-M6 (two candidate diameters each).
pilots = [[3, 2.5], [3, 2.7], [4, 3.3], [4, 3.5], [5, 4.2], [5, 4.4], [6, 5.0], [6, 5.2]];
translate([0, 90, 0]) difference() {
  cube([len(pilots) * 12, 16, 10]);
  for (i = [0 : len(pilots) - 1]) {
    translate([6 + i * 12, 10, -1]) cylinder(d = pilots[i][1], h = 12);
    translate([6 + i * 12, 3.5, 10]) code_label(mm1(pilots[i][1]), 10.01, 2);
  }
}

// Part C: holes for M3 heat-set inserts (outer diameter about 4.6-5.0 mm depending on
// brand; record the insert brand and its datasheet hole size with the result).
inserts = [4.0, 4.2, 4.4];
translate([0, 115, 0]) difference() {
  cube([len(inserts) * 14, 16, 8]);
  for (i = [0 : len(inserts) - 1]) {
    translate([7 + i * 14, 10, 2]) cylinder(d = inserts[i], h = 7);
    translate([7 + i * 14, 3.5, 8]) code_label(mm1(inserts[i]), 8.01, 2);
  }
}
translate([len(pilots) * 6, 140, 0]) linear_extrude(0.6) text(version, size = 3, halign = "center");
