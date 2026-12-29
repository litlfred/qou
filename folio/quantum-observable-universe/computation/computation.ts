import { chapter, section } from "../../schema/builders";

/**
 * Computation: normal forms, confinement, and what can be computed in the tile
 * transcription (owner approval 2026-12-28, litlfred/qou#21446). Closes Volume I
 * after the Information chapter. Statements name no particle; Volume II writes
 * the braid words and applies them.
 */
export default chapter({
  title: "Computation",
  label: "chap:computation",
  sections: [
    section({
      title: "Normal forms",
      label: "sec:computation-normal-forms",
      blocks: [
        "computation-chapter-thread",
        "computation-normal-forms-intro",
        "nuclear-groebner-reduction",
        "nuclear-groebner-reduction-proof",
        "nuclear-groebner-reduction-scope",
        "hecke-gs-monotone-transfer",
        "hecke-permutahedron-sweep",
        "separated-support-count",
        "separated-support-count-proof",
        "inductive-gb-reduction",
        "inductive-gb-reduction-proof",
        "inductive-gb-reduction-separation",
        "box-braid-irreducibility",
        "box-braid-irreducibility-proof",
        "crystal-reduction-readings",
        "crystal-reduction-readings-proof",
      ],
    }),
    section({
      title: "Confinement levels",
      label: "sec:computation-confinement-levels",
      blocks: [
        "computation-confinement-levels-intro",
        "confinement-level",
        "confinement-level-exists",
        "confinement-level-exists-proof",
        "confinement-level-unique",
        "confinement-level-unique-proof",
        "confinement-level-all-braids",
        "confinement-level-all-braids-proof",
        "confinement-level-properties",
        "confinement-local-constancy",
        "confinement-local-constancy-proof",
        "confinement-level-unique-local-constancy",
        "graded-trace-block-sum",
        "graded-trace-block-sum-proof",
        "graded-trace-residue-vanishing",
        "graded-trace-residue-vanishing-proof",
        "graded-markov-trace-from-gs-filtration",
        "graded-markov-trace-from-gs-filtration-proof",
        "gb-residue-spectral-sum",
        "gb-residue-spectral-sum-proof",
        "cemetery-group",
        "cemetery-group-remark",
        "cemetery-group-emergence",
        "cemetery-group-emergence-proof",
      ],
    }),
  ],
});
