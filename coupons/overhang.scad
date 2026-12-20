// Coupon O1: overhang quality per angle without support.
// Each fin leans further from vertical. Judge the underside per ../method.md,
// test O1 (grade 0-3) and measure the droop under the tip with a caliper.
include <lib.scad>

version = "O1-v1";
angles = [20, 30, 40, 45, 50, 55, 60, 70];   // degrees from vertical
height = 15;
width = 10;
pitch = 16;

for (i = [0 : len(angles) - 1]) {
  translate([i * pitch, 0, 0]) {
    cube([width, 4, 2]);
    // A fin of constant thickness leaning by the given angle.
    multmatrix([[1, 0, 0, 0], [0, 1, tan(angles[i]), 0], [0, 0, 1, 0]])
      translate([0, 0, 0]) cube([width, 2, height]);
    translate([width / 2, -4, 0]) linear_extrude(0.6) text(str(angles[i]), size = 3, halign = "center");
  }
}
translate([pitch * len(angles) / 2, -10, 0]) linear_extrude(0.6) text(version, size = 2.6, halign = "center");
