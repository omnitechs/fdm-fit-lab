# Test method for the FDM design-rules coupons

Version 1, 9 December 2026. Applies to the coupons in `coupons/` with version suffix `-v1`.

## Equipment and materials

- Printer: the production Bambu Lab P1S (0.4 mm nozzle) with the same slicer profiles the
  workshop prints customer orders with. Record the printer, nozzle, profile name and layer
  height in every CSV row. A result from the A1 mini is recorded separately, never pooled.
- Materials: PLA and PETG from stock; ASA and TPU only when a spool is in the workshop.
  Record brand, colour and lot (from the spool label) and whether and how long the spool was
  dried before printing.
- Measuring tools: digital caliper with 0.01 mm resolution, checked against a gauge block
  before each session; pin gauges in 0.05 mm steps for holes; feeler gauges. Record the tool.

## Printing

1. Slice each coupon with the standard profile; change no setting per coupon.
2. Print three replicates per material on different plates or plate positions (centre, front
   left, back right). Record the plate position.
3. Let parts cool on the plate, remove them without bending and condition them for 24 hours
   at room temperature. Record the room temperature and relative humidity at measurement.

## Tests

| Code | Coupon         | Measure                                                                                                                                                                                                | Record                                                                             |
| ---- | -------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------- |
| H1   | hole-size      | Largest pin gauge that enters each hole by hand without force; vertical and horizontal holes separately                                                                                                | `nominal_mm`, `measured_mm`, `orientation` (vertical / horizontal)                 |
| C1   | peg-clearance  | Each peg in each hole: fit class `none` (does not enter), `press` (needs a vice or mallet), `push` (by hand with force), `slide` (moves freely without play you can feel), `loose` (play you can feel) | `clearance_mm`, `fit_class`                                                        |
| W1   | wall-thickness | Caliper at mid-height; then press the wall top sideways with one finger: `ok`, `bends`, `breaks`, or `incomplete` (gaps in the print)                                                                  | `nominal_mm`, `measured_mm`, `result`                                              |
| O1   | overhang       | Underside grade 0 (clean) to 3 (loops hanging down), plus the droop under the tip with a caliper                                                                                                       | `angle_deg`, `grade`, `measured_mm`                                                |
| T1   | threads        | Printed bolt in each nut: `none`, `tight`, `runs`, `loose`; tapped pilot holes: tap by hand, `ok` / `splits` / `strips`; inserts: install at the insert maker's temperature, `ok` / `loose` / `bulges` | `nominal_mm`, `clearance_mm`, `fit_class` or `result`, insert brand in `notes`     |
| S1   | snap-fit       | Engage and release by hand until the beam cracks, the hook no longer holds, or 200 cycles; record cycles and failure mode                                                                              | `nominal_mm` (beam thickness), `orientation` (flat / standing), `cycles`, `result` |

## What a published value means

- A hole shrinkage value is the mean of the measured replicates with its range and n.
- A recommended clearance is the smallest clearance that gave the wanted fit class in every
  replicate of that material, with the printer and profile it applies to.
- A snap-fit result states the cycles reached per thickness and orientation, not a lifetime.
- Results apply to the recorded printer, profile and material batch only.

## When a result looks wrong

Re-measure first. If the value stays out of line, print the coupon again with the same file
before changing anything. Never delete a row; mark it with `excluded=yes` and a reason in
`notes`, and the analysis leaves it out.
