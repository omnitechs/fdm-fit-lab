// Shared helpers for the OmniTechs FDM test coupons (tools/fdm-tests).
// Units: millimetres. Every coupon carries an engraved code so a measurement
// can be traced back to the exact file version and parameter value.

$fn = 96;

// Engrave a short code on the top face of a part whose top is at height z.
module code_label(txt, z, size = 3.2, depth = 0.4) {
  translate([0, 0, z - depth + 0.01])
    linear_extrude(depth)
      text(txt, size = size, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}

// Label text for a millimetre value as written in the parameter list, e.g. 0.05 -> "0.05".
function mm1(v) = str(v);
