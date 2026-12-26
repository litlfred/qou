import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:indecomposable-quotient-prune",
  title: "Products vanish in the quotient by the decomposable part",
  lean: { ref: "qou:QOU.Eightfold.IndecomposableQuotient.mkQ_mul_eq_zero" },
  uses: ["rem:k-theory-period-rosetta"],
  tags: ["k-theory", "k_3-indecomposable", "depth-filtration", "linear-algebra", "no-go"],
  proofs: ["prf:indecomposable-quotient-prune"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 7). Covers IndecomposableQuotientPrune (namespace QOU.Eightfold.IndecomposableQuotient). General linear algebra: R a commutative ring, A1, A2 R-modules, mul an R-bilinear map; the decomposable submodule is defined as the span of products, so the vanishing is immediate from the definition. The descent of a degree-0 action needs the stated compatibility hypothesis hcompat. `unit_smul_eq_self` is `one_smul`. The identification of A1, A2 and the quotient with the depth-1 stratum, the weight-2 piece and K_3^ind is a reading, not in Lean. Sorry-free; any commutative ring." },
  ],
});
