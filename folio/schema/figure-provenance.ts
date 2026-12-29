/**
 * Figures made by a simulator or a script, cited like any other source.
 *
 * A figure's provenance record lives in `figures/<id>.provenance.json`
 * (schema `qou-figure-provenance/v1`, typology `typologies/figure-provenance.json`,
 * directory `figures` in qou.json). It names the tool and its commit, the
 * parameters, the seed, the Lean declarations the drawing depends on, the
 * hash of the output and the date. `scripts/figure-from-simulator.mjs` writes
 * it for a simulator; `scripts/check-figure-provenance.ts` checks it.
 *
 * `generatedFigure()` is the one call an author makes. It returns an ordinary
 * `diagram` block (the existing `meta.file` figure convention, so the LaTeX
 * renderer places the image) whose caption ends with the record's
 * "Generated with: ..." line, whose `meta.provenance` points at the record,
 * and, for a simulator, whose `simulator` ref opens the live panel at the same
 * view (the viewer's [simulate] button). Nothing is copied by hand, so the
 * caption cannot drift from the record.
 *
 * @module folio/schema/figure-provenance
 */
import { readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { dirname, join } from "node:path";
import { diagram } from "./builders";

const ROOT = join(dirname(fileURLToPath(import.meta.url)), "..", "..");

export interface FigureProvenanceRecord {
  $schema: "qou-figure-provenance/v1";
  id: string;
  title?: string;
  generator: {
    kind: "simulator" | "script";
    ref?: string;
    title?: string;
    path: string;
    commit?: string | null;
    engine?: string | null;
    files?: Record<string, string>;
  };
  view?: string | null;
  params: Record<string, number | string | boolean>;
  seed: number | null;
  select?: string | null;
  lean: string[];
  uses?: string[];
  empiricalInputs: boolean;
  output: { path: string; mime?: string; sha256?: string; pdf?: string };
  sceneUrl?: string;
  generatedAt?: string;
  generatedBy?: string;
  generatedWith?: string;
}

/** Read `figures/<slug>.provenance.json` for `fig:<slug>`. */
export function figureProvenance(id: string): FigureProvenanceRecord {
  const slug = id.replace(/^fig:/, "");
  const path = join(ROOT, "figures", `${slug}.provenance.json`);
  const rec = JSON.parse(readFileSync(path, "utf8")) as FigureProvenanceRecord;
  if (rec.id !== id) throw new Error(`${path}: id ${rec.id} does not match ${id}`);
  if (!rec.generatedWith) throw new Error(`${path}: no generatedWith line; run the generator first`);
  return rec;
}

/** Escape the record's plain-text citation line for a caption (which is TeX-bearing markdown). */
function captionSafe(s: string): string {
  return s.replace(/\$/g, "\\$");
}

/**
 * A figure block built from its provenance record.
 *
 *   export default generatedFigure({
 *     label: "fig:facet-split-net-depth2",
 *     caption: "The unfolded net of the chiral q-tetrahedron after two splits ...",
 *     uses: ["prop:facet-stellar-area-split"],
 *   });
 */
export function generatedFigure(opts: {
  label: string;
  caption: string;
  title?: string;
  uses?: string[];
  tags?: string[];
  /** Author-tracking notes; passed through to the block unchanged. */
  authorNotes?: Parameters<typeof diagram>[0]["authorNotes"];
}) {
  const rec = figureProvenance(opts.label);
  const file = rec.output.pdf ?? rec.output.path;
  const altFile = rec.output.pdf ? rec.output.path : undefined;
  return diagram({
    label: opts.label,
    title: opts.title ?? rec.title,
    caption: `${opts.caption} ${captionSafe(rec.generatedWith!)}`,
    uses: opts.uses ?? rec.uses ?? [],
    tags: [...(opts.tags ?? []), "figure", "generated-figure"],
    ...(opts.authorNotes ? { authorNotes: opts.authorNotes } : {}),
    ...(rec.generator.kind === "simulator" && rec.generator.ref
      ? { simulator: { ref: rec.generator.ref, ...(rec.view ? { view: rec.view } : {}) } }
      : {}),
    meta: {
      file,
      ...(altFile ? { altFile } : {}),
      generator: rec.generator.path,
      provenance: `figures/${opts.label.replace(/^fig:/, "")}.provenance.json`,
      lean: rec.lean,
    },
  } as Parameters<typeof diagram>[0]);
}
