import { chapter, section } from "../../schema/builders";

/**
 * Chapter 0: Introduction.
 *
 * Written for a mathematically literate reader who has not met category
 * theory or the paper's physics vocabulary. One level of sections, with no
 * subsections (owner, 2026-11-30; restructured per owner card 2026-12-01,
 * A1–A3):
 *   lead Overview              — unheaded 3-paragraph concrete picture,
 *                                3-calibration discipline, and roadmap.
 *   0.1  Key results           — plain-English summary of mathematical and
 *                                empirical results with derivation status.
 *   0.2  Philosophical Ramblings — observations and motivation (Einstein,
 *                                Heisenberg, Wigner, Leibniz, Noether).
 *   0.3  Physics               — the aether parameter, state space and knots,
 *                                from structure to numbers, mathematics and
 *                                measurement, and the 26-parameter SM table.
 *   0.4  For physicists        — two-photon hadron and Eightfold tables,
 *                                followed by Classification once the physics
 *                                vocabulary is in place.
 *   0.5  Mathematics           — why commutative rings replace the reals, then
 *                                the Named choices table (N1–N29) at the end
 *                                (owner, 2026-12-03).
 *   0.6  Chapter overview      — chapter-by-chapter walkthrough.
 * (The authors' note is its own chapter, `authors-note/`, after this one.)
 */
export default chapter({
  tabLabel: "I",
  title: "Introduction",
  label: "chap:introduction",
  sections: [
    section({
      title: "Introduction",
      label: "sec:introduction-opening",
      lead: true,
      blocks: [
        "intro-opening",
      ],
    }),
    section({
      title: "Key results",
      label: "sec:introduction-key-results",
      blocks: [
        "intro-key-results",
      ],
    }),
    section({
      title: "Philosophical Ramblings",
      label: "sec:introduction-philosophical-ramblings",
      blocks: [
        "intro",
      ],
    }),
    section({
      title: "Physics",
      label: "sec:introduction-physics",
      renamedFrom: [
        "sec:introduction-aether-parameter",
        "sec:introduction-substrate-parameter",
        "sec:introduction-state-space-knots",
        "sec:introduction-structure-to-numbers",
        "sec:introduction-mathematics-measurement",
      ],
      blocks: [
        "intro-substrate-parameter",
        "intro-particles-as-knots",
        "intro-structure-to-numbers",
        "intro-model-and-measurement",
        "intro-sm-26-parameters",
      ],
    }),
    section({
      title: "For physicists",
      label: "sec:introduction-for-physicists",
      blocks: [
        "intro-gg-hadron-highlights",
        "intro-eightfold-status",
        "intro-classification",
      ],
    }),
    section({
      title: "Mathematics",
      label: "sec:introduction-mathematics",
      renamedFrom: ["sec:introduction-why-not-the-reals"],
      blocks: [
        "intro-why-not-the-reals",
        "intro-named-choices",
      ],
    }),
    section({
      title: "Chapter overview",
      label: "sec:chapter-overview",
      blocks: [
        "chapter-overview",
      ],
    }),
  ],
});
