// Coupon W1: the thinnest wall that prints complete and stands up to handling.
// Measure each wall with a caliper at mid-height; then apply the handling check
// in ../method.md, test W1 (press with a finger, record bend or break).
include <lib.scad>

version = "W1-v1";
walls = [0.4, 0.6, 0.8, 1.0, 1.2, 1.6, 2.0];   // designed wall thickness
height = 20;
length = 20;
gap = 6;

// Base plate under all walls; the walls stand on it.
translate([-4, -8, 0]) cube([len(walls) * (gap + 2) + 8, length + 8, 2]);
for (i = [0 : len(walls) - 1]) {
  translate([i * (gap + 2), 0, 0]) cube([walls[i], length, height]);
  translate([i * (gap + 2) + walls[i] / 2, -4, 2]) linear_extrude(0.6)
    text(mm1(walls[i]), size = 2, halign = "center", valign = "center");
}
translate([len(walls) * (gap + 2) / 2, -12, 0]) linear_extrude(0.6) text(version, size = 2.6, halign = "center");
