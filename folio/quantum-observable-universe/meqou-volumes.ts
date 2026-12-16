/**
 * MEQOU volume map: which chapter of this paper belongs to which volume of
 * *The Mechanics and Elements of Quantum Observable Universes*, and which
 * chapters form the separate Appendices part.
 *
 * Owner rulings (docs/coordination/owner-rulings.md):
 *  - 2026-11-28: the monograph is to be split into separate papers MEQOU 0,
 *    I, II, ..., in logical order. Volume 0 tells a physicist where the
 *    results and key formulas are. Nothing outside a comparison chapter may
 *    depend on one.
 *  - 2026-12-10: appendices are a separate "Appendices" part, not inside the
 *    last volume, holding computational tables and material not suited to the
 *    exposition.
 *  - 2026-12-10: one structure for both the PDF Parts and this map, with the
 *    volume names Prologue; Braided Monoidal Foundations; Transcription; The
 *    Gauge Category and its Standard-Model Representations; Particles, Matter
 *    and Dynamics; Empirical Comparisons.
 *
 * The paper manifest (./quantum-observable-universe.ts) lists the chapters in
 * this order and opens each volume from I on with a `partTitle` banner of the
 * volume's title; the Appendices chapter opens with a banner too. Volume 0 has
 * no banner: the chapters before the first Part are the front matter.
 *
 * Two things stand between this map and separate volume PDFs, and
 * `scripts/check-meqou-volumes.ts` measures the first:
 *
 *  1. Forward dependencies across volumes. A block whose `uses[]` names a block
 *     in a LATER volume cannot be compiled in its own volume. The checker
 *     prints the count and the worst chapter pairs.
 *  2. Pipeline support. A paper manifest resolves each chapter as
 *     `<paperDir>/<dir>/<dir>.ts`, so a volume paper cannot yet list a chapter
 *     that lives in this directory, and labels across papers need the
 *     `paper-dir:label` form.
 *
 * Every chapter directory in the paper manifest must appear here exactly once,
 * either in a volume or in `appendices`. The checker enforces that.
 */

export interface MeqouVolume {
  /** Roman numeral, "0" for the prologue. */
  number: string;
  title: string;
  /** Chapter directories, in reading order. May be empty while a volume is planned. */
  chapters: string[];
  /**
   * Planned outline (sections, or chapters for a volume whose chapters are
   * not yet in the paper). Planning data only: nothing here is rendered.
   */
  outline?: string[];
  /**
   * Chapters (a subset of `chapters`) that compare model quantities with
   * experiment. Nothing outside them may depend on them.
   */
  comparison?: string[];
}

export const MEQOU_TITLE = "The Mechanics and Elements of Quantum Observable Universes";

export const meqouVolumes: MeqouVolume[] = [
  {
    number: "0",
    title: "Prologue",
    chapters: ["introduction", "authors-note"],
    // Owner, 2026-11-28 18:52Z. Dense mathematics is kept to one column with a
    // brief explanation of the notation, and every formula is cross-linked to
    // its home in a later volume.
    outline: [
      "0.0 Overview of content",
      "0.0.1 Document outline, with the reading paths for physicists and for mathematicians",
      "0.0.2 Structure of the knowledge graph: document, Lean, compute, linearized paper",
      "0.0.3 Author's note",
      "0.1 Introduction, philosophy and motivation",
      "0.2 For the physicist",
      "0.3 For the mathematician",
      "0.4 Accuracy and derivation status",
    ],
  },
  {
    number: "I",
    title: "Braided Monoidal Foundations",
    chapters: [
      "quantum-universes",
      "quantum-observable-universes",
      "quantum-networks-and-entanglement",
      "lifting-and-descent",
    ],
  },
  {
    number: "II",
    title: "Transcription",
    chapters: [
      "models-of-qous",
      "braids-and-knots",
      "mass-endomorphism",
      "climax-volume-mass",
      "brings-surface",
    ],
  },
  {
    number: "III",
    title: "The Gauge Category and its Standard-Model Representations",
    // Owner card 2026-12-10: "Approve the plan (Recommended)". Built from the
    // gauge category alone: the particle chapters of Volume IV cite this
    // volume, and it cites none of them. The completeness theorem that reads
    // it through the particle layer stays in the Standard Model appendix.
    // The chapters hold their section openers; the blocks arrive section by
    // section (SM-2 to SM-10).
    chapters: [
      "sm-crossings-gauge",
      "sm-strands-chirality",
      "sm-hypercharge-orientation",
      "sm-flavour-generations",
      "sm-couplings-mixing",
    ],
    outline: [
      "III.1 Crossings and their gauge realisation",
      "III.1.1 Crossing data",
      "III.1.2 Hecke realisation and the hypercharge invariant",
      "III.2 Strands, exchange and chirality",
      "III.2.1 Exchange channels",
      "III.2.2 Generations from strand counts",
      "III.3 Hypercharge as an orientation",
      "III.3.1 The sign problem",
      "III.3.2 Strands as elliptic quotients",
      "III.3.3 Slots",
      "III.4 Flavour multiplets and generations",
      "III.4.1 Multiplets",
      "III.4.2 Generations",
      "III.5 Couplings and mixing as structure",
      "III.5.1 Couplings",
      "III.5.2 Mixing",
      "III.5.3 Scales",
    ],
  },
  {
    number: "IV",
    title: "Particles, Matter and Dynamics",
    chapters: [
      "knots-particles-confinement",
      "eightfold-way",
      "mass-theory",
      "nuclear-interactions",
      "molecular-construction",
      "organic-chemistry",
      "fluid-dynamics",
      "stochastic-mechanics",
      "information-theory",
      "measurement-observation",
      "gravity-spacetime",
    ],
  },
  {
    number: "V",
    title: "Empirical Comparisons",
    chapters: ["predicted-spectra", "observations"],
    comparison: ["predicted-spectra", "observations"],
  },
];

/** Title of the part that follows the last volume. */
export const APPENDICES_TITLE = "Appendices";

/**
 * The Appendices part, in order: computational tables, reference data and
 * material not suited to the exposition. It belongs to no volume.
 */
export const appendices: string[] = [
  "appendix-knot-periodic-table",
  "appendix-mass-binding-algorithms",
  "appendix-standard-model",
  "appendix-surreals",
  "appendix-formalisation-notes",
  "notation",
  "appendix-classical-results",
];
