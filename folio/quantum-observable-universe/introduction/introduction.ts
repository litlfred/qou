import { chapter, section } from "../../schema/builders";

/**
 * Chapter 0: Introduction.
 *
 * Structure set by the owner 2026-11-28 (recorded in
 * docs/coordination/owner-rulings.md), superseding the single-Overview
 * layout of 2026-10-10. The former Authors' Note chapter (chap:authors-note)
 * is folded in as 0.0.2 and 0.0.3; its section labels are kept.
 *   0.0    Overview of content
 *   0.0.1    Document outline, with reading routes for physicists and
 *            mathematicians, and the chapter-by-chapter outline
 *   0.0.2    Structure of the knowledge graph (document, Lean, compute,
 *            linearised paper): authoring, verification, compute
 *   0.0.3    Author's note: status and contributions
 *   0.1    Introduction and motivation
 *   0.2    For the physicist (key formulas, knots, hadrons, SM families)
 *   0.3    For the mathematician (objects, derivation chain)
 *   0.4    Accuracy and derivation status
 */
export default chapter({
  tabLabel: "I",
  title: "Introduction",
  label: "chap:introduction",
  sections: [
    section({
      title: "Overview of content",
      label: "sec:introduction-content-overview",
      blocks: [],
      subsections: [
        section({
          title: "Document outline",
          label: "sec:introduction-document-outline",
          renamedFrom: ["sec:chapter-overview"],
          blocks: [
            "intro-document-outline",
            "intro-reference-assets",
            "chapter-overview",
          ],
        }),
        section({
          title: "Structure of the knowledge graph",
          label: "sec:introduction-knowledge-graph",
          blocks: [
            "intro-kg-structure",
          ],
          subsections: [
            section({
              title: "Authoring method",
              label: "sec:authors-note-authoring",
              blocks: ["authors-note-authoring"],
            }),
            section({
              title: "Verification and source",
              label: "sec:authors-note-verification",
              blocks: ["authors-note-verification"],
            }),
            section({
              title: "Compute infrastructure",
              label: "sec:authors-note-compute",
              blocks: ["authors-note-compute"],
            }),
          ],
        }),
        section({
          title: "Simulators",
          label: "sec:introduction-simulations",
          blocks: ["intro-simulations"],
        }),
        section({
          title: "Author's note",
          label: "sec:authors-note-status",
          blocks: [
            "authors-note-status",
          ],
          subsections: [
            section({
              title: "Contributions and authorship",
              label: "sec:authors-note-contributions",
              blocks: ["authors-note-contributions"],
            }),
          ],
        }),
      ],
    }),
    section({
      title: "Introduction",
      label: "sec:introduction-motivation",
      blocks: [
        "intro",
      ],
      subsections: [
        section({
          title: "The aether parameter",
          label: "sec:introduction-aether-parameter",
          renamedFrom: ["sec:introduction-substrate-parameter"],
          blocks: [
            "intro-substrate-parameter",
          ],
        }),
        section({
          title: "Why a general ring, not only the real numbers",
          label: "sec:introduction-why-not-the-reals",
          blocks: [
            "intro-why-not-the-reals",
          ],
        }),
      ],
    }),
    section({
      title: "For the physicist",
      label: "sec:introduction-for-physicists",
      blocks: [
        "intro-for-physicists",
      ],
      subsections: [
        section({
          title: "State space and knots",
          label: "sec:introduction-state-space-knots",
          blocks: [
            "intro-particles-as-knots",
            "intro-gg-hadron-highlights",
            "intro-eightfold-status",
          ],
        }),
      ],
    }),
    section({
      title: "For the mathematician",
      label: "sec:introduction-for-mathematicians",
      blocks: [
        "intro-for-mathematicians",
      ],
      subsections: [
        section({
          title: "From structure to numbers",
          label: "sec:introduction-structure-to-numbers",
          blocks: [
            "intro-structure-to-numbers",
          ],
        }),
      ],
    }),
    section({
      title: "Accuracy and derivation status",
      label: "sec:introduction-mathematics-measurement",
      blocks: [
        "intro-model-and-measurement",
        "intro-sm-26-parameters",
      ],
      subsections: [
        section({
          title: "Accuracy dashboard",
          label: "sec:authors-note-accuracy-dashboard",
          blocks: ["accuracy-dashboard"],
        }),
      ],
    }),
  ],
});
