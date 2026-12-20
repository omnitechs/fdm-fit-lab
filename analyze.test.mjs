// Synthetic fixture rows only exercise the arithmetic; they are marked synthetic=yes and
// analyse({ publish: true }) refuses them, so they can never become published values.
import { test } from "node:test";
import assert from "node:assert/strict";
import { analyse, parseCsv } from "./analyze.mjs";

const header =
  "row_id,test,material,orientation,nominal_mm,clearance_mm,angle_deg,measured_mm,fit_class,grade,cycles,result,excluded,synthetic";
const csv = [
  header,
  "1,H1,PLA,vertical,5,,,4.8,,,,,,yes",
  "2,H1,PLA,vertical,5,,,4.9,,,,,,yes",
  "3,H1,PLA,vertical,5,,,1.0,,,,,yes,yes",
  "4,C1,PLA,,,0.2,,,slide,,,,,yes",
  "5,C1,PLA,,,0.2,,,push,,,,,yes",
  "6,S1,PETG,flat,1.5,,,,,,40,cracked,,yes",
  "7,S1,PETG,flat,1.5,,,,,,55,cracked,,yes",
].join("\n");

test("hole rows give mean, shrinkage, range and n, without excluded rows", () => {
  const out = analyse(parseCsv(csv), { lang: "en" });
  assert.match(out.holes, /\| PLA \| vertical \| 5 \| 4\.85 \| 0\.15 \| 4\.80–4\.90 \| 2 \|/u);
});

test("a clearance with different fits across replicates is reported as mixed", () => {
  assert.match(
    analyse(parseCsv(csv), { lang: "nl" }).clearance,
    /\| PLA \| 0,2 \| wisselend \| 2 \|/u,
  );
});

test("snap-fit cycles are reported as a range per thickness and orientation", () => {
  assert.match(
    analyse(parseCsv(csv), { lang: "en" }).snap,
    /\| PETG \| 1\.5 \| flat \| 40–55 \| cracked \| 2 \|/u,
  );
});

test("publishing refuses synthetic rows", () => {
  assert.throws(() => analyse(parseCsv(csv), { publish: true }), /synthetic rows/u);
});

test("quoted CSV fields keep their commas", () => {
  const [row] = parseCsv('a,b\n"x, y",2\n');
  assert.equal(row.a, "x, y");
});

test("publishing requires an explicit declaration for every row", () => {
 for (const value of ["", "YES", "Yes", undefined])
   assert.throws(() => analyse([{synthetic:value}],{publish:true}), /synthetic/);
 assert.doesNotThrow(() => analyse(parseCsv(csv.replaceAll(",yes\n",",no\n").replace(/yes$/, "no")), {publish:true}));
});
