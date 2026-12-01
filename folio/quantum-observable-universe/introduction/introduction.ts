import { chapter, section } from "../../schema/builders";

/**
 * Chapter 0: Introduction.
 *
 * Written for a mathematically literate reader who has not met category
 * theory or the paper's physics vocabulary. One level of sections, with no
 * subsections (owner, 2026-11-30: the contents showed sections with their
 * own subsections, "They should all be one"; "0.0 is 'Overview' 0.1 is
 * 'Philosophical Ramblings'"; "physics 0.2 and math is 0.3"; "0.0 should be
 * overview and key results"):
 *   0.0  Overview and key results — what the paper is, its key results with
 *                                   their status, and how the introduction
 *                                   is arranged.
 *   0.1  Classification           — structures, states and particle words,
 *                                   each forced, a named choice, or open
 *                                   (owner #10666, Phase 1).
 *   0.2  Named choices            — the single register of named choices
 *                                   (owner card 2026-12-01, "Add register").
 *   0.3  Philosophical Ramblings  — the observations and the motivation
 *                                   (Einstein, Heisenberg, Wigner, Leibniz,
 *                                   Noether) for the axiomatic definitions
 *                                   and the choice of mathematical tools;
 *                                   the whole former Overview opening (owner
 *                                   card 2026-12-01, "All in ramblings").
 *   0.4  Physics                  — the aether parameter, state space and
 *                                   knots, from structure to numbers,
 *                                   mathematics and measurement.
 *   0.5  Mathematics              — why not the real numbers.
 *   0.6  Chapter overview         — chapter-by-chapter walkthrough.
 * The former subsection titles are now the titles of their blocks.
 * (The authors' note is its own chapter, `authors-note/`, after this one.)
 */
export default chapter({
  tabLabel: "I",
  title: "Introduction",
  label: "chap:introduction",
  sections: [
    section({
      title: "Overview and key results",
      label: "sec:introduction-overview-key-results",
      blocks: [
        "intro-overview-key-results",
      ],
    }),
    section({
      // Owner, 2026-12-01 (#10666): "Phased reframe (Rec.)", Phase 1; outline card
      // "Approve, (c) = pointer (Rec.)"; register card "Add register (Rec.)".
      title: "Classification",
      label: "sec:introduction-classification",
      blocks: [
        "intro-classification",
      ],
    }),
    section({
      title: "Named choices",
      label: "sec:introduction-named-choices",
      blocks: [
        "intro-named-choices",
      ],
    }),
    section({
      title: "Philosophical Ramblings",
      label: "sec:introduction-philosophical-ramblings",
      renamedFrom: ["sec:introduction-overview"],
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
      // Owner, 2026-12-01 (#10666): "table 4 5 is heavy to lead.. put in
      // "for phsyciscs". put AFTER table 6". The γγ hadron and Eightfold
      // tables follow the Standard Model parameter table.
      title: "For physicists",
      label: "sec:introduction-for-physicists",
      blocks: [
        "intro-gg-hadron-highlights",
        "intro-eightfold-status",
      ],
    }),
    section({
      title: "Mathematics",
      label: "sec:introduction-mathematics",
      renamedFrom: ["sec:introduction-why-not-the-reals"],
      blocks: [
        "intro-why-not-the-reals",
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
