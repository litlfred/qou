/**
 * Types for the simulator library. Prose and examples: simulators/README.md.
 *
 *   simulators/lib/qou-sim.js            -> window.QouSim (page side)
 *   simulators/lib/figure-provenance.js  -> globalThis.QouFigureProvenance
 *   simulators/lib/qou-mesh.mjs          -> loadQouMesh() (the qou-mesh wasm engine)
 *   simulators/lib/headless.mjs          -> openSimulators() (Node, Playwright)
 */

/** A scalar URL parameter, as a sim: block's view lists it. */
export type ParamValue = number | string | boolean;
export type Params = Record<string, ParamValue>;

/** What a page passes to QouSim.register. */
export interface QouSimMeta {
  /** The sim: block label in the KG, e.g. "sim:facet-split-net". */
  ref: string;
  title: string;
  /** CSS selector of the default svg or canvas to export. */
  figure: string;
  /** What computed the drawing, e.g. "qou-mesh 0.1.0". */
  engine?: string;
  /** The current parameters: the same names the block's views use. */
  getParams?: () => Params;
  /** The computed values the figure draws, as plain JSON (exact "p/q" strings where exact). */
  getData?: () => unknown;
  /** Rust or Python code (repository paths) that computes the same values. */
  mirrors?: string[];
  /** Package-qualified Lean declarations the drawing depends on, e.g. "qou:Foo.bar". */
  lean?: string[];
  /** KG labels the drawing depends on. */
  uses?: string[];
  /** True if any measured value entered the drawing. */
  empiricalInputs?: boolean;
  /** "screenshot": the figure is HTML, not svg/canvas; only the headless driver can take it (PNG). */
  capture?: "screenshot";
}

export interface ExportedFigure {
  mime: "image/svg+xml" | "image/png";
  encoding: "utf8" | "base64";
  data: string;
}

export interface SimData {
  ref: string | null;
  params: Params;
  seed: number | null;
  data: unknown;
}

export interface QouSimApi {
  /** URL query parameters, as strings. */
  readonly params: Record<string, string>;
  /** ?seed=, or null. */
  readonly seed: number | null;
  /** ?embed=1: elements marked data-qou-chrome are hidden. */
  readonly embed: boolean;
  /** A seeded PRNG in [0, 1) (mulberry32); same seed, same sequence. */
  rng(): () => number;
  register(meta: QouSimMeta): void;
  /** Call once the first drawing is on screen. */
  ready(): void;
  isReady(): boolean;
  meta(): QouSimMeta | null;
  exportElement(select?: string): ExportedFigure;
  record(fig: ExportedFigure, id?: string, select?: string): Promise<ProvenanceRecord>;
  data(): SimData;
  /**
   * Write URL parameters into controls ({q: "#sl-q", view: "input[name=view]"}) and
   * return a getParams that reads them back, typed.
   */
  bind(spec: Record<string, string>): () => Params;
  /** Mark elements as chrome: hidden under ?embed=1. */
  chrome(...selectors: string[]): void;
}

/** postMessage protocol between a host page and a simulator iframe. */
export type HostToSim =
  | { type: "qou-sim-export"; id?: string; select?: string }
  | { type: "qou-sim-data"; id?: string };
export type SimToHost =
  | { type: "qou-sim-ready"; meta: (Pick<QouSimMeta, "ref" | "title" | "figure"> & { capture: "screenshot" | null }) | null }
  | { type: "qou-sim-figure"; id?: string; figure: ExportedFigure; record: ProvenanceRecord }
  | { type: "qou-sim-figure"; id?: string; error: string }
  | ({ type: "qou-sim-data"; id?: string } & SimData)
  | { type: "qou-sim-data"; id?: string; error: string };

/** qou-figure-provenance/v1 (typology typologies/figure-provenance.json). */
export interface ProvenanceRecord {
  $schema: "qou-figure-provenance/v1";
  "@context"?: object;
  /** fig:<kebab> */
  id: string;
  type?: "prov:Entity";
  title: string;
  generator: {
    kind: "simulator" | "script";
    ref?: string;
    title?: string;
    path: string;
    commit?: string | null;
    sha256?: string | null;
    engine?: string | null;
    files?: Record<string, string>;
    uncommittedChanges?: string[];
  };
  view?: string | null;
  params: Params;
  seed: number | null;
  select?: string | null;
  theme?: "light" | "dark";
  lean: string[];
  uses?: string[];
  empiricalInputs: boolean;
  pdf?: boolean;
  viewport?: { width: number; height: number };
  output: { path: string; mime?: string; sha256?: string; pdf?: string };
  sceneUrl?: string;
  generatedAt?: string;
  generatedBy?: string;
  generatedWith?: string;
}

export interface QouFigureProvenanceApi {
  SCHEMA: "qou-figure-provenance/v1";
  CONTEXT: object;
  /** The "Generated with: ..." citation line. */
  generatedWith(rec: ProvenanceRecord): string;
  /** The page URL (repository-relative) that reproduces the figure. */
  sceneUrl(rec: ProvenanceRecord, extra?: Record<string, ParamValue>): string;
  paramList(params: Params): string;
  /** Field-level problems; empty when valid. */
  validate(rec: ProvenanceRecord): string[];
}

declare global {
  interface Window { QouSim: QouSimApi }
  // eslint-disable-next-line no-var
  var QouFigureProvenance: QouFigureProvenanceApi;
}
