#!/usr/bin/env node
/**
 * sim.mjs — the simulators from the command line, for shells and for other
 * languages (Python: subprocess.run([...], capture_output=True), json.loads).
 *
 *   node scripts/sim.mjs list                                  # ref, page, views, engine
 *   node scripts/sim.mjs data   <sim:ref> [view] [k=v ...]     # JSON: params + computed values
 *   node scripts/sim.mjs render <sim:ref> [view] [k=v ...] --out fig.svg [--select "#id"]
 *
 * A view is a named view of the sim: block (simulators/index.json); k=v pairs
 * override or add parameters. `data` prints what the page's
 * QouSim.register({getData}) returns, or data: null where the page has none
 * yet. `render` writes the figure (svg or png) and prints its sha256. Nothing
 * here writes a provenance record: for a paper figure use
 * scripts/figure-from-simulator.mjs.
 */
import { readFile, writeFile } from "node:fs/promises";
import { createHash } from "node:crypto";
import { join, resolve } from "node:path";

const ROOT = resolve(new URL("..", import.meta.url).pathname);
const index = JSON.parse(await readFile(join(ROOT, "simulators/index.json"), "utf8"));
const [cmd, ref, ...rest] = process.argv.slice(2);

function usage(msg) {
  if (msg) console.error(msg);
  console.error("usage: node scripts/sim.mjs list | data <sim:ref> [view] [k=v ...] | render <sim:ref> [view] [k=v ...] --out FILE [--select SEL]");
  process.exit(2);
}

if (cmd === "list") {
  for (const s of index.simulators) {
    console.log(`${s.ref}\t${s.page}\t${s.contract ? "contract" : "no contract"}\t${s.engine || "-"}\tviews: ${s.views.map((v) => v.name).join(", ")}`);
  }
  process.exit(0);
}
if (cmd !== "data" && cmd !== "render") usage();
const sim = index.simulators.find((s) => s.ref === ref);
if (!sim) usage(`unknown simulator ${ref}; see: node scripts/sim.mjs list`);
if (!sim.contract) usage(`${ref} (${sim.page}) does not speak the QouSim contract yet`);

const opts = {};
const kv = [];
let viewName = null;
for (let i = 0; i < rest.length; i++) {
  const a = rest[i];
  if (a.startsWith("--")) opts[a.slice(2)] = rest[++i];
  else if (a.includes("=")) kv.push(a.split(/=(.*)/s).slice(0, 2));
  else viewName = a;
}
const view = viewName ? sim.views.find((v) => v.name === viewName) : sim.views[0];
if (!view) usage(`${ref} has no view ${viewName}; views: ${sim.views.map((v) => v.name).join(", ")}`);
const params = { ...view.params, ...Object.fromEntries(kv) };

const { openSimulators } = await import("../simulators/lib/headless.mjs");
const sims = await openSimulators({ root: ROOT });
try {
  if (cmd === "data") {
    const d = await sims.data({ path: sim.page, params, seed: opts.seed == null ? null : Number(opts.seed) });
    console.log(JSON.stringify({ ...d, view: view.name, page: sim.page }, null, 2));
  } else {
    if (!opts.out) usage("render needs --out FILE");
    const f = await sims.render({ path: sim.page, params, select: opts.select || null, seed: opts.seed == null ? null : Number(opts.seed) });
    await writeFile(opts.out, f.bytes);
    console.log(JSON.stringify({ out: opts.out, mime: f.mime, sha256: createHash("sha256").update(f.bytes).digest("hex"), engine: f.engine, files: f.files }));
  }
} finally {
  await sims.close();
}
