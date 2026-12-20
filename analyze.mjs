// Turns tools/fdm-tests measurement CSV rows into the tables of the design-rules page.
// Usage: node analyze.mjs <measurements.csv> [--publish] [--lang nl|en]
// --publish refuses synthetic rows (test fixtures) so they can never reach the page.
import { readFileSync } from "node:fs";
import { pathToFileURL } from "node:url";

export function parseCsv(text) {
  const rows = [];
  let field = "",
    row = [],
    quoted = false;
  for (let i = 0; i < text.length; i++) {
    const c = text[i];
    if (quoted) {
      if (c === '"' && text[i + 1] === '"') {
        field += '"';
        i++;
      } else if (c === '"') quoted = false;
      else field += c;
    } else if (c === '"') quoted = true;
    else if (c === ",") {
      row.push(field);
      field = "";
    } else if (c === "\n" || c === "\r") {
      if (c === "\r" && text[i + 1] === "\n") i++;
      row.push(field);
      field = "";
      if (row.some((value) => value !== "")) rows.push(row);
      row = [];
    } else field += c;
  }
  row.push(field);
  if (row.some((value) => value !== "")) rows.push(row);
  const [header, ...body] = rows;
  return body.map((cells) =>
    Object.fromEntries(header.map((name, i) => [name, (cells[i] ?? "").trim()])),
  );
}

const HEAD = {
  nl: {
    holes: [
      "Materiaal",
      "Richting",
      "Ontwerp (mm)",
      "Gemeten gemiddeld (mm)",
      "Kleiner dan ontwerp (mm)",
      "Bereik (mm)",
      "n",
    ],
    clearance: ["Materiaal", "Speling per kant (mm)", "Passing in alle proefstukken", "n"],
    walls: ["Materiaal", "Ontwerp (mm)", "Gemeten gemiddeld (mm)", "Resultaat", "n"],
    overhang: [
      "Materiaal",
      "Hoek vanaf verticaal (°)",
      "Gemiddeld cijfer (0-3)",
      "Doorzakking gemiddeld (mm)",
      "n",
    ],
    snap: ["Materiaal", "Dikte arm (mm)", "Printrichting", "Cycli (min-max)", "Faalwijze", "n"],
    threads: ["Materiaal", "Maat (mm)", "Speling (mm)", "Resultaat", "n"],
    mixed: "wisselend",
    meta: "Printer, profiel en materiaalpartij per rij staan in de bijbehorende CSV.",
  },
  en: {
    holes: [
      "Material",
      "Orientation",
      "Design (mm)",
      "Measured mean (mm)",
      "Smaller than design (mm)",
      "Range (mm)",
      "n",
    ],
    clearance: ["Material", "Clearance per side (mm)", "Fit in every replicate", "n"],
    walls: ["Material", "Design (mm)", "Measured mean (mm)", "Result", "n"],
    overhang: ["Material", "Angle from vertical (°)", "Mean grade (0-3)", "Mean droop (mm)", "n"],
    snap: [
      "Material",
      "Beam thickness (mm)",
      "Print orientation",
      "Cycles (min-max)",
      "Failure mode",
      "n",
    ],
    threads: ["Material", "Size (mm)", "Clearance (mm)", "Result", "n"],
    mixed: "mixed",
    meta: "Printer, profile and material batch per row are in the accompanying CSV.",
  },
};

const num = (value) => (value === "" || value === undefined ? NaN : Number(value));
const mean = (values) => values.reduce((sum, value) => sum + value, 0) / values.length;
const fmt = (value, lang) =>
  (Number.isFinite(value) ? value.toFixed(2) : "–").replace(".", lang === "nl" ? "," : ".");
const fmtIn = (value, lang) => String(value).replace(".", lang === "nl" ? "," : ".");

function groupBy(rows, keys) {
  const groups = new Map();
  for (const row of rows) {
    const key = keys.map((name) => row[name]).join("|");
    if (!groups.has(key)) groups.set(key, []);
    groups.get(key).push(row);
  }
  return [...groups.values()].sort(
    (a, b) =>
      keys
        .map((name) =>
          isNaN(num(a[0][name]))
            ? String(a[0][name]).localeCompare(String(b[0][name]))
            : num(a[0][name]) - num(b[0][name]),
        )
        .find((d) => d !== 0) ?? 0,
  );
}

const same = (values, lang) => (new Set(values).size === 1 ? values[0] : HEAD[lang].mixed);
const table = (headers, rows) =>
  [
    `| ${headers.join(" | ")} |`,
    `|${headers.map(() => "---").join("|")}|`,
    ...rows.map((cells) => `| ${cells.join(" | ")} |`),
  ].join("\n");

export function analyse(rows, { publish = false, lang = "nl" } = {}) {
  if (publish && rows.some((row) => row.synthetic?.toLowerCase() !== "no"))
    throw new Error("synthetic rows present: remove fixtures and mark measured rows synthetic=no");
  const used = rows.filter((row) => row.excluded !== "yes");
  const by = (test) => used.filter((row) => row.test === test);
  const h = HEAD[lang];
  const out = {};
  out.holes = table(
    h.holes,
    groupBy(by("H1"), ["material", "orientation", "nominal_mm"]).map((g) => {
      const measured = g.map((row) => num(row.measured_mm)).filter(Number.isFinite);
      const nominal = num(g[0].nominal_mm);
      return [
        g[0].material,
        g[0].orientation,
        fmtIn(nominal, lang),
        fmt(mean(measured), lang),
        fmt(nominal - mean(measured), lang),
        `${fmt(Math.min(...measured), lang)}–${fmt(Math.max(...measured), lang)}`,
        String(measured.length),
      ];
    }),
  );
  out.clearance = table(
    h.clearance,
    groupBy(by("C1"), ["material", "clearance_mm"]).map((g) => [
      g[0].material,
      fmtIn(g[0].clearance_mm, lang),
      same(
        g.map((row) => row.fit_class),
        lang,
      ),
      String(g.length),
    ]),
  );
  out.walls = table(
    h.walls,
    groupBy(by("W1"), ["material", "nominal_mm"]).map((g) => [
      g[0].material,
      fmtIn(g[0].nominal_mm, lang),
      fmt(mean(g.map((row) => num(row.measured_mm)).filter(Number.isFinite)), lang),
      same(
        g.map((row) => row.result),
        lang,
      ),
      String(g.length),
    ]),
  );
  out.overhang = table(
    h.overhang,
    groupBy(by("O1"), ["material", "angle_deg"]).map((g) => [
      g[0].material,
      g[0].angle_deg,
      fmt(mean(g.map((row) => num(row.grade))), lang),
      fmt(mean(g.map((row) => num(row.measured_mm)).filter(Number.isFinite)), lang),
      String(g.length),
    ]),
  );
  out.threads = table(
    h.threads,
    groupBy(by("T1"), ["material", "nominal_mm", "clearance_mm"]).map((g) => [
      g[0].material,
      fmtIn(g[0].nominal_mm, lang),
      fmtIn(g[0].clearance_mm || "–", lang),
      same(
        g.map((row) => row.fit_class || row.result),
        lang,
      ),
      String(g.length),
    ]),
  );
  out.snap = table(
    h.snap,
    groupBy(by("S1"), ["material", "nominal_mm", "orientation"]).map((g) => {
      const cycles = g.map((row) => num(row.cycles)).filter(Number.isFinite);
      return [
        g[0].material,
        fmtIn(g[0].nominal_mm, lang),
        g[0].orientation,
        `${Math.min(...cycles)}–${Math.max(...cycles)}`,
        same(
          g.map((row) => row.result),
          lang,
        ),
        String(g.length),
      ];
    }),
  );
  out.meta = h.meta;
  return out;
}

if (import.meta.url === pathToFileURL(process.argv[1] ?? "").href) {
  const [file, ...flags] = process.argv.slice(2);
  if (!file) {
    console.error("usage: node analyze.mjs <measurements.csv> [--publish] [--lang nl|en]");
    process.exit(2);
  }
  const lang = flags.includes("--lang") ? flags[flags.indexOf("--lang") + 1] : "nl";
  const result = analyse(parseCsv(readFileSync(file, "utf8")), {
    publish: flags.includes("--publish"),
    lang,
  });
  for (const [name, text] of Object.entries(result)) console.log(`\n<!-- ${name} -->\n${text}`);
}
