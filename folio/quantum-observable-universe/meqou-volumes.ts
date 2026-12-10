/**
 * MEQOU volume map: which existing chapter of this paper belongs to which
 * volume of *The Mechanics and Elements of Quantum Observable Universes*.
 *
 * Owner ruling 2026-11-28 (docs/coordination/owner-rulings.md): the monograph
 * is to be split into separate papers MEQOU 0, I, II, ..., in logical order.
 * Volume 0 is the entry point that tells a physicist where the results and key
 * formulas are. Comparisons with experimental data sit in one marked
 * comparison chapter at the end of Volumes V and VI, and no proof cites them.
 *
 * This file is DATA ONLY and changes nothing that is rendered. The paper
 * manifest (./quantum-observable-universe.ts) still lists every chapter in its
 * current order. Two things stand between this map and separate volume PDFs,
 * and `scripts/check-meqou-volumes.ts` measures the first:
 *
 *  1. Forward dependencies across volumes. A block whose `uses[]` names a block
 *     in a LATER volume cannot be compiled in its own volume. The checker
 *     prints the count and the worst chapter pairs; the baseline is recorded
 *     in the PR that added this file.
 *  2. Pipeline support. A paper manifest resolves each chapter as
 *     `<paperDir>/<dir>/<dir>.ts`, so a volume paper cannot yet list a chapter
 *     that lives in this directory, and labels across papers need the
 *     `paper-dir:label` form.
 *
 * Every chapter directory in the paper manifest must appear here exactly once,
 * either in a volume or in `annexes`. The checker enforces that.
 */

export interface MeqouVolume {
  /** Roman numeral, "0" for the prolegomena. */
  number: string;
  title: string;
  /** Chapter directories, in reading order. */
  chapters: string[];
  /**
   * Planned section outline, when the owner has fixed one. Planning data
   * only: the sections are written in the chapters themselves.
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
    title: "Prolegomena",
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
    title: "Quantum Universes and their Models",
    chapters: [
      "quantum-universes",
      "quantum-observable-universes",
      "models-of-qous",
      "lifting-and-descent",
    ],
  },
  {
    number: "II",
    title: "Braids, Hecke Algebras and the Mass Endomorphism",
    chapters: ["braids-and-knots", "quantum-networks-and-entanglement", "mass-endomorphism", "climax-volume-mass"],
  },
  {
    number: "III",
    title: "Bring's Surface",
    chapters: ["brings-surface"],
  },
  {
    number: "IV",
    title: "The Gauge Category and its Standard-Model Representations",
    // Owner card 2026-12-10: "Approve the plan (Recommended)". Built from the
    // gauge category alone: the particle chapters of Volume V cite this
    // volume, and it cites none of them. The completeness theorem that reads
    // it through the particle layer stays in the Standard Model annex.
    chapters: [
      "sm-crossings-gauge",
      "sm-strands-chirality",
      "sm-hypercharge-orientation",
      "sm-flavour-generations",
      "sm-couplings-mixing",
    ],
    outline: [
      "IV.1 Crossings and their gauge realisation",
      "IV.1.1 Crossing data",
      "IV.1.2 Hecke realisation and the hypercharge invariant",
      "IV.2 Strands, exchange and chirality",
      "IV.2.1 Exchange channels",
      "IV.2.2 Generations from strand counts",
      "IV.3 Hypercharge as an orientation",
      "IV.3.1 The sign problem",
      "IV.3.2 Strands as elliptic quotients",
      "IV.3.3 Slots",
      "IV.4 Flavour multiplets and generations",
      "IV.4.1 Multiplets",
      "IV.4.2 Generations",
      "IV.5 Couplings and mixing as structure",
      "IV.5.1 Couplings",
      "IV.5.2 Mixing",
      "IV.5.3 Scales",
    ],
  },
  {
    number: "V",
    title: "Particles and Couplings",
    chapters: [
      "knots-particles-confinement",
      "eightfold-way",
      "mass-theory",
      "predicted-spectra",
      // Whole chapter for now; its nuclear sections move to Volume VI's
      // comparison chapter in a later PR.
      "observations",
    ],
    comparison: ["observations"],
  },
  {
    number: "VI",
    title: "Nuclei, Atoms and Molecules",
    chapters: [
      "nuclear-interactions",
      "molecular-construction",
      "organic-chemistry",
    ],
  },
  {
    number: "VII",
    title: "Dynamics, Information and Emergence",
    chapters: [
      "gravity-spacetime",
      "fluid-dynamics",
      "stochastic-mechanics",
      "information-theory",
      "measurement-observation",
    ],
  },
];

/** Annex chapter directory -> the volume it is to travel with. */
export const annexes: Record<string, string> = {
  "appendix-knot-periodic-table": "VI",
  "appendix-mass-binding-algorithms": "VI",
  "appendix-standard-model": "V",
  "appendix-surreals": "I",
  "appendix-formalisation-notes": "0",
  notation: "0",
  "appendix-classical-results": "0",
};
