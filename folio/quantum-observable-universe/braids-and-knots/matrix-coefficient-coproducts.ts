import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:matrix-coefficient-coproducts",
  title: "The coproducts of $\\mathcal{O}_q(SU(2))$, the Sweedler algebra and $R[X]$ are matrix-coefficient coproducts",
  lean: { ref: "qou:Coproduct.matrix_coefficient_coproducts",
    validation: "not_checked",
  },
  uses: ["prop:uq-sl2-bialgebra"],
  proofs: ["prf:matrix-coefficient-coproducts"],
  tags: ["bialgebra", "coproduct", "matrix-coefficients", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/MatrixCoefficientCoproducts.lean (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). The three cases are oqSU2_coprod_unique, sweedler_comul_unique (with sweedler_isMatrixCounit) and addComul_unique; the module has no sorry and no axiom." },
    { kind: "status", date: "2026-12-26", body: "lean.ref now names the bundle theorem Coproduct.matrix_coefficient_coproducts, which states the general uniqueness (IsMatrixCoproduct.unique), the three cases (generation, the matrix-coefficient property, uniqueness) and the Sweedler counit, so the referenced declaration carries the whole statement (re-review fail 2026-12-26, r2)." },
  ],
});
