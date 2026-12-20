// Coupon S1: cantilever snap fits per beam thickness and print orientation.
// Each beam has a hook that engages a fixed window frame. Print the set twice:
// orientation = "flat" (beam in the XY plane, layers along the beam) and
// orientation = "standing" (beam along Z, layers across the beam). Count
// engage/release cycles until a crack or a permanent set per ../method.md, test S1.
include <lib.scad>

version = "S1-v1";
orientation = "flat";                 // "flat" or "standing"
thicknesses = [1.0, 1.2, 1.5, 1.8, 2.0];
beam_len = 15;                        // free length of the cantilever
beam_w = 6;                           // beam width
hook = 1.0;                           // undercut depth (deflection needed to engage)
hook_len = 2.5;

module beam(t) {
  // Base block, cantilever and a hook wedge on top of the tip: a vertical retaining
  // face at x = 10 + beam_len - hook_len and a lead-in slope to the tip.
  x0 = 10 + beam_len - hook_len;
  cube([10, beam_w, 6]);
  translate([10, 0, 0]) cube([beam_len, beam_w, t]);
  translate([0, beam_w, 0]) rotate([90, 0, 0]) linear_extrude(beam_w)
    polygon([[x0, t], [x0 + hook_len, t], [x0, t + hook]]);
  translate([2, beam_w / 2, 6]) linear_extrude(0.5) text(mm1(t), size = 2.2, halign = "left", valign = "center");
}

// Catch block. Lay the beam's base block on the pedestal (the cantilever then floats
// 3 mm above the table) and slide the beam tip-first in +x. The bar sits 0.2 mm above
// the beam's top face, so the lead-in slope deflects the beam by about `hook`; at the
// engaged position (base block at x 0..10) the hook's vertical face snaps behind the
// bar and holds against pulling back. Pressing the tip down to release and pulling
// the beam out again completes one cycle.
module frame(t) {
  lift = 3;
  bar_x = 10 + beam_len - hook_len - 2;      // the bar ends where the retaining face sits
  translate([-12, 0, 0]) cube([22, beam_w + 8, lift]);                // pedestal
  for (y = [0, beam_w + 6]) {
    translate([0, y, 0]) cube([bar_x + 2, 2, 1.6]);                    // side rails
    translate([bar_x, y, 0]) cube([2, 2, lift + t + 0.2 + 3]);         // posts
  }
  translate([bar_x, 0, lift + t + 0.2]) cube([2, beam_w + 8, 3]);      // bar
}

for (i = [0 : len(thicknesses) - 1]) {
  translate([0, i * (beam_w + 14) + 4, 0])
    if (orientation == "flat") beam(thicknesses[i]);
    else translate([0, 0, 10 + beam_len]) rotate([0, 90, 0]) beam(thicknesses[i]);
  translate([40, i * (beam_w + 14), 0]) frame(thicknesses[i]);
}
translate([20, -8, 0]) linear_extrude(0.6) text(str(version, " ", orientation), size = 2.6, halign = "center");
