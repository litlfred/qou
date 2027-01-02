/**
 * MEQOU volume map: which existing chapter of this paper belongs to which
 * volume of *Models and Empirics of Quantum Observable Universes*.
 *
 * Owner rulings 2026-12-29 (docs/coordination/owner-rulings.md): four
 * volumes numbered from 0, each to become its own paper, plus an Annexes
 * paper: 0 Foundations (with the front matter), 1 Geometry and Mass, 2 The
 * Standard Model and Matter, 3 Empirics. This replaces the three volumes of
 * 2026-12-18 (I Mechanics, II, III) and the seven of 2026-11-28 (MEQOU 0-VI).
 * Comparisons with experimental data sit in Volume 3, over R = the real
 * numbers, and nothing in Volumes 0-2 cites them. Epic bean qou-mvsp.
 *
 * This file is DATA ONLY and changes nothing that is rendered. The paper
 * manifest (../quantum-observable-universe/meqou-foundations.ts) still lists every chapter in its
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
  /** Arabic numeral from "0" (owner ruling 2026-12-29). */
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
  /**
   * Chapters (a subset of `chapters`) that summarise the whole work, such as
   * the introduction. Their forward citations are not dependencies.
   */
  summary?: string[];
}

export const MEQOU_TITLE = "Models and Empirics of Quantum Observable Universes";

export const meqouVolumes: MeqouVolume[] = [
  {
    // Owner rulings 2026-12-29: the volumes are numbered from 0 (20:44Z), the
    // front matter opens the first volume (card "Open Vol 0 with it"), and the
    // former Volume I splits in two (card "Split and renumber 0-3", 20:48Z).
    // The front matter summarises every volume, so the checker does not count
    // its forward citations (`summary`).
    number: "0",
    title: "Foundations",
    chapters: [
      "introduction",
      "authors-note",
      "quantum-universes",
      "dynamics-of-the-vacuum",
      "quantum-observable-universes",
      "one-strand-of-any-degree",
      "models-of-qous",
      "lifting-and-descent",
      "braids-and-knots",
      "quantum-networks-and-entanglement",
      "surreal-and-period-foundations",
      "measurement-observation",
    ],
    summary: ["introduction", "authors-note"],
    // Owner, 2026-11-28 18:52Z: the outline of the front matter. Dense
    // mathematics is kept to one column with a brief explanation of the
    // notation, and every formula is cross-linked to its home in a later volume.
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
    // The second half of the former Volume I (Mechanics, owner 2026-12-18):
    // quantum geometry, Bring's surface and the mass endomorphism. No particle
    // is named.
    number: "1",
    title: "Geometry and Mass",
    chapters: [
      "q-geometry",
      "knot-stokes-data",
      "brings-surface",
      "mass-endomorphism",
      "climax-volume-mass",
      "mechanics-of-the-aether",
      "fluid-dynamics",
    ],
  },
  {
    // Formerly Volume II. Title: owner tap 2026-12-29 ("Elements" from
    // 2026-12-18). Opens with a definitions section (photon, hadron, electron,
    // neutron, ...); its main content explains the Standard Model and the
    // eightfold way for a reader with only a passing acquaintance with them.
    // The emergence chapters close it because they cite mass-theory and
    // particle blocks.
    number: "2",
    title: "The Standard Model and Matter",
    chapters: [
      "particles-defined",
      "photon-observation",
      "pair-production",
      "sm-forces-and-charges",
      "sm-qed",
      "sm-qcd",
      "sm-weak-force",
      "sm-one-generation",
      "sm-pieces",
      "knots-particles-confinement",
      "eightfold-way",
      "mass-theory",
      "mass-habiro-plancherel",
      "mass-archimedean-realisation",
      "nuclear-interactions",
      "molecular-construction",
      "organic-chemistry",
      "gravity-spacetime",
      "stochastic-mechanics",
      "information-theory",
    ],
  },
  {
    // Formerly Volume III. Owner ruling 2026-12-18 (17:31Z): "Volume III =
    // Empirical Comparisons. Assume R=real numbers for ease." Each comparison
    // cites the lemma or definition that defines the model and shows the
    // results. The whole volume is the comparison quarantine: nothing in
    // Volumes 0-2 may cite it.
    number: "3",
    title: "Empirics",
    chapters: ["predicted-spectra", "observations", "standard-model-comparisons", "predictions-and-falsifiers"],
    comparison: ["predicted-spectra", "observations", "standard-model-comparisons", "predictions-and-falsifiers"],
  },
];

/**
 * Annex chapter directory -> the volume it is to travel with. The annexes
 * form one Appendices part after Volume 3 (owner ruling 2026-12-10; an Annexes paper from 2026-12-29); this
 * map only says which volume's indices list them.
 */
export const annexes: Record<string, string> = {
  "appendix-knot-periodic-table": "2",
  "appendix-mass-binding-algorithms": "2",
  "appendix-standard-model": "2",
  "appendix-surreals": "1",
  "appendix-formalisation-notes": "0",
  notation: "0",
  "appendix-classical-results": "0",
  // Split out of appendix-mass-binding-algorithms (qou-mba8, owner card 2026-12-27); they travel with its volume.
  "appendix-knot-stokes-data": "2",
  "appendix-finite-duality": "2",
  "appendix-transfer-matrices": "2",
  // Moved out of the Author's Note (referee critique 2026-12-29); it travels with Volume 0.
  "appendix-closed-access-index": "0",
};
