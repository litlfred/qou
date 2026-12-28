/**
 * MEQOU volume map: which existing chapter of this paper belongs to which
 * volume of *The Mechanics, Elements, and Empirics of Quantum Observable Universes*.
 *
 * Owner ruling 2026-12-18 (docs/coordination/owner-rulings.md): three
 * volumes, I Mechanics, II Elements, III Empirics, after front
 * matter. This replaces the seven-volume split of 2026-11-28 (MEQOU 0-VI).
 * Comparisons with experimental data sit in Volume III, over R = the real
 * numbers, and nothing in Volumes I-II cites them.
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

export const MEQOU_TITLE = "The Mechanics, Elements, and Empirics of Quantum Observable Universes";

export const meqouVolumes: MeqouVolume[] = [
  {
    // Front matter, not a volume (owner ruling 2026-12-18: three volumes).
    // It summarises all three volumes, so the checker does not count its
    // forward citations.
    number: "0",
    title: "Front Matter",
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
    // Owner ruling 2026-12-18 (17:31Z): "Vol 1 title = Mechanics". The
    // vacuum, braid interactions, models and three-dimensional quantum
    // geometry; no particle is named.
    number: "I",
    title: "Mechanics",
    chapters: [
      "quantum-universes",
      "dynamics-of-the-vacuum",
      "quantum-observable-universes",
      "models-of-qous",
      "lifting-and-descent",
      "braids-and-knots",
      "quantum-networks-and-entanglement",
      "q-geometry",
      "brings-surface",
      "mass-endomorphism",
      "climax-volume-mass",
      "mechanics-of-the-aether",
    ],
  },
  {
    // Owner ruling 2026-12-18 (17:31Z): "Vol II = Elements". Opens with a
    // definitions section (photon, hadron, electron, neutron, ...); its main
    // content explains the Standard Model and the eightfold way for a reader
    // with only a passing acquaintance with them. The emergence chapters
    // close it because they cite mass-theory and particle blocks.
    number: "II",
    title: "Elements",
    chapters: [
      "particles-defined",
      "photon-observation",
      "sm-forces-and-charges",
      "sm-qed",
      "sm-qcd",
      "sm-weak-force",
      "sm-one-generation",
      "knots-particles-confinement",
      "eightfold-way",
      "mass-theory",
      "mass-habiro-plancherel",
      "mass-archimedean-realisation",
      "particle-particle-interaction",
      "nuclear-interactions",
      "molecular-construction",
      "organic-chemistry",
      "gravity-spacetime",
      "fluid-dynamics",
      "stochastic-mechanics",
      "information-theory",
      "measurement-observation",
    ],
  },
  {
    // Owner ruling 2026-12-18 (17:31Z): "Volume III = Empirical
    // Comparisons. Assume R=real numbers for ease." Each comparison cites
    // the lemma or definition that defines the model and shows the results.
    // The whole volume is the comparison quarantine: nothing in Volumes I-II
    // may cite it.
    number: "III",
    title: "Empirics",
    chapters: ["predicted-spectra", "observations", "predictions-and-falsifiers"],
    comparison: ["predicted-spectra", "observations", "predictions-and-falsifiers"],
  },
];

/**
 * Annex chapter directory -> the volume it is to travel with. The annexes
 * form one Appendices part after Volume III (owner ruling 2026-12-10); this
 * map only says which volume's indices list them.
 */
export const annexes: Record<string, string> = {
  "appendix-knot-periodic-table": "II",
  "appendix-mass-binding-algorithms": "II",
  "appendix-standard-model": "II",
  "appendix-surreals": "I",
  "appendix-formalisation-notes": "0",
  notation: "0",
  "appendix-classical-results": "0",
  // Split out of appendix-mass-binding-algorithms (qou-mba8, owner card 2026-12-27); they travel with its volume.
  "appendix-knot-stokes-data": "II",
  "appendix-finite-duality": "II",
  "appendix-transfer-matrices": "II",
};
