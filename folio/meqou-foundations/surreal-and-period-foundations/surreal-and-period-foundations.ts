import { chapter, section } from "../../schema/builders";

/**
 * Non-Archimedean Valuations, Surreal Gradings, and Period Algebra (qou-axp1 Tranche A13).
 *
 * General mathematical results promoted from Annex D into Volume 0 for reuse across
 * arbitrary quantum observable universes without any particle-specific structure.
 */
export default chapter({
  title: "Non-Archimedean Valuations, Surreal Gradings, and Period Algebra",
  label: "chap:surreal-and-period-foundations",
  sections: [
    section({
      title: "Geometric $q$-adic valuation and affine $\\{2\\}_q$-division dynamics",
      label: "sec:q-affine-holonomy-and-valuation",
      blocks: [
        "surreal-and-period-foundations-intro",
        "skein-two-q-adic-valuation",
        "q-affine-balanced-holonomy",
        "q-affine-balanced-holonomy-proof",
        "q-affine-syracuse-lift",
        "q-affine-syracuse-lift-proof",
        "q-affine-bounded-window",
        "q-affine-bounded-window-proof",
        "q-affine-convergence",
        "q-affine-convergence-proof",
      ],
    }),
    section({
      title: "Surreal birthday gradings, sign expansions, Tarski decision depth, and blow-up calculus",
      label: "sec:surreal-birthdays-sign-expansions-and-blowup",
      blocks: [
        "surreal-birthday-grading",
        "braid-hecke-sign-sequence",
        "surreal-conway-gonshor-expansion",
        "surreal-conway-gonshor-expansion-proof",
        "two-row-tableau-birthday-grading",
        "two-row-tableau-birthday-grading-proof",
        "ordered-field-tarski-sign-depth",
        "ordered-field-tarski-sign-depth-proof",
        "surreal-standard-part-functor",
        "surreal-named-blowup-calculus",
      ],
    }),
    section({
      title: "Invariant Hom-groups, formal period-weight grading, and rational transcendence transfer",
      label: "sec:invariant-hom-and-period-weight-algebra",
      blocks: [
        "categorical-invariant-hom-group",
        "laurent-period-weight-grading",
        "laurent-period-weight-grading-proof",
        "rational-volume-transcendence-transfer",
        "rational-volume-transcendence-transfer-proof",
      ],
    }),
  ],
});
