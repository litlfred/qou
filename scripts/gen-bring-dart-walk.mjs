// node scripts/gen-bring-dart-walk.mjs [--check]
//
// Writes simulators/bring_braids_3d/dart_walk.json: the 120-dart shortest-walk table of Bring's {5,4} map,
// copied from the sorry-free Lean file QOU/BringsSurface/HurwitzDartWalkAndChevalleyWeilA5.lean
// (optWalkTable, indexed by the Lehmer code of the dart in S5). Moves: G straight on, L and R the turns round
// a pentagon, A back along the same side. The simulator uses it to draw the closed walk W(beta; tau_Bring)
// of hurwitz-dart-walk-and-chevalley-weil-a5, item 2.
import { readFileSync, writeFileSync } from "node:fs";

const root = new URL("../", import.meta.url);
const lean = readFileSync(
  new URL("folio/quantum-observable-universe/lean/QOU/BringsSurface/HurwitzDartWalkAndChevalleyWeilA5.lean", root),
  "utf8",
);
const body = lean.split("def optWalkTable : Array (List CellMove) := #[")[1].split("\n]")[0];
const code = { geo: "G", turnL: "L", turnR: "R", uturn: "A" };
const table = [...body.matchAll(/\[([^\]]*)\]/g)].map((m) =>
  m[1].trim() ? m[1].split(",").map((s) => code[s.trim().replace(/^\./, "")]) : [],
);
if (table.length !== 120 || table.some((w) => w.some((x) => !x))) throw Error("could not read the table");
const text =
  JSON.stringify(
    {
      source: "folio/quantum-observable-universe/lean/QOU/BringsSurface/HurwitzDartWalkAndChevalleyWeilA5.lean#optWalkTable",
      moves: "G = A S^2 straight on, L = A S, R = A S^3, A = (0 1); S = (1 2 3 4); right multiplication",
      table: table.map((w) => w.join("")),
    },
    null,
    1,
  ) + "\n";
const out = new URL("simulators/bring_braids_3d/dart_walk.json", root);
if (process.argv.includes("--check")) {
  if (readFileSync(out, "utf8") !== text) {
    console.error("dart_walk.json is out of date: run node scripts/gen-bring-dart-walk.mjs");
    process.exit(1);
  }
  console.log("dart_walk.json is current");
} else {
  writeFileSync(out, text);
  console.log("wrote", out.pathname);
}
