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
 *   0.3  Chapter overview      — chapter-by-chapter walkthrough.
 *   0.4  A worked miniature    — the Solomon link T(2,4) from braid word to
 *                                Hecke algebra, two-row Markov trace, local
 *                                patch q_0, and empirical comparison.
 *   0.5  For physicists        — the accuracy dashboard (moved from the
 *                                authors' note, owner 2026-12-03), the aether deformation parameter, state space and knots,
 *                                from structure to numbers, mathematics and
 *                                measurement, the 26-parameter SM table, the
 *                                two-photon hadron and Eightfold tables, then
 *                                Classification (the former
 *                                Physics and For physicists sections, merged
 *                                on owner card 2026-12-03), then the Named
 *                                choices register (moved back here from
 *                                Mathematics, owner 2026-12-11).
 *   0.6  Mathematics           — why commutative rings replace the reals,
 *                                the transcription boundary, and the
 *                                results-for-mathematicians tables.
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
      title: "Volume and chapter overview",
      label: "sec:chapter-overview",
      blocks: [
        "chapter-overview",
      ],
    }),
    section({
      title: "A worked miniature: the Solomon link from braid word to measurement",
      label: "sec:introduction-worked-miniature",
      blocks: [
        "intro-worked-miniature",
      ],
    }),
    section({
      title: "For physicists",
      label: "sec:introduction-for-physicists",
      renamedFrom: [
        "sec:introduction-physics",
        "sec:introduction-aether-parameter",
        "sec:introduction-substrate-parameter",
        "sec:introduction-state-space-knots",
        "sec:introduction-structure-to-numbers",
        "sec:introduction-mathematics-measurement",
      ],
      blocks: [
        "accuracy-dashboard",
        "intro-substrate-parameter",
        "intro-particles-as-knots",
        "intro-structure-to-numbers",
        "intro-model-and-measurement",
        "intro-observation-as-cut",
        "intro-sm-26-parameters",
        "intro-sm-completeness-synopsis",
        "intro-gg-hadron-highlights",
        "intro-eightfold-status",
        "intro-classification",
        "intro-named-choices",
      ],
    }),
    section({
      title: "Mathematics",
      label: "sec:introduction-mathematics",
      renamedFrom: ["sec:introduction-why-not-the-reals"],
      blocks: [
        "intro-why-not-the-reals",
        "intro-where-pieces-come-from",
        "intro-functor-boundary-architecture",
        "pre-transcription-functor-boundary-spine",
        "pre-transcription-functor-boundary-spine-proof",
        "intro-math-highlights",
      ],
    }),
  ],
});
