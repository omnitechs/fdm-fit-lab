# FDM Fit Lab

[English](README.md) · [Nederlands](README.nl.md) · [Deutsch](README.de.md) · [Français](README.fr.md)

Measure how holes, clearances and snap fits change on your printer with six OpenSCAD coupons and a CSV analyser.

![Model preview: H1   /   HOLE GAUGES, O1   /   OVERHANGS](preview.png)

## Try a fit report in 30 seconds

Use Node.js 24. No package install or printer is required for the demo.

```sh
node analyze.mjs data/demo.csv --lang en
```

| Synthetic example | Reading | Interpretation |
|---|---|---|
| 5 mm vertical hole | 4.80 and 4.90 mm | Mean 4.85 mm, undersize 0.15 mm |
| 0.20 mm per side | Slide and push | Mixed fit. Repeat before choosing a clearance |

These numbers illustrate the arithmetic only. [Inspect the example report](example.md). Switch to `--lang nl` for Dutch tables.

## Which coupon should I print?

| Question | OpenSCAD source | Record |
|---|---|---|
| Why does a pin bind? | [Hole size](coupons/hole-size.scad) | Largest gauge that enters freely, split by orientation |
| Will two parts slide? | [Peg clearance](coupons/peg-clearance.scad) | Fit at each gap per side |
| Can I make this shell thinner? | [Wall thickness](coupons/wall-thickness.scad) | Thickness and failure mode |
| Where does the underside sag? | [Overhang](coupons/overhang.scad) | Angle from vertical and grade |
| Will the fastener engage? | [Threads](coupons/threads.scad) | Fit or insert outcome |
| Does the clip survive repeated use? | [Snap fit](coupons/snap-fit.scad) | Cycles and failure mode |

## Run your own experiment

The full thread plate is computationally expensive in OpenSCAD 2021.01. Allow ample memory and time for rendering. Start with the hole gauge for a quicker trial.

1. Keep the coupons together with `lib.scad`. Open a source in OpenSCAD 2021.01 or newer, render with F6 and export STL. Inspect the slice before printing.
2. Follow the [measurement protocol](method.md) and [record sheet](forms/measurement-record.md). Hold the profile constant across replicates.
3. Copy [the CSV header](data/measurements-template.csv) into a file per printer, profile and lot. Use decimal points. Mark real rows `synthetic=no` and document exclusions.
4. Run `node analyze.mjs data/measurements.csv --lang en --publish`. This prints Markdown locally and rejects undeclared or synthetic rows. It cannot verify physical measurements.

**Can I combine two printers?** Keep input files separate. The analyser groups by feature and material and would pool different settings. A fit applies to the tested setup only.

## Test locally

Run from the repository root after installing the dependencies above.

```sh
node --test
```

## Source and further reading

Built by [OmniTechs](https://omnitechs.nl/) in the Netherlands. [Read the workshop guide on 3D printing tolerances and clearance](https://omnitechs.nl/en/knowledge-base/3d-printing-tolerances-and-clearance).

[Download a release](https://github.com/omnitechs/fdm-fit-lab/releases) · [Contribute](CONTRIBUTING.md) · [Cite this software](CITATION.cff) · [MIT license](LICENSE)
