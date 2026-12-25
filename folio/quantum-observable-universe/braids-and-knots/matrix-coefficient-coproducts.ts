import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:matrix-coefficient-coproducts",
  title: "The coproducts of $\\mathcal{O}_q(SU(2))$, the Sweedler algebra and $R[X]$ are matrix-coefficient coproducts",
  lean: { ref: "qou:Coproduct.oqSU2_coprod_unique",
    validation: "not_checked",
  },
  uses: ["prop:uq-sl2-bialgebra"],
  proofs: ["prf:matrix-coefficient-coproducts"],
  tags: ["bialgebra", "coproduct", "matrix-coefficients", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/MatrixCoefficientCoproducts.lean (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). The three cases are oqSU2_coprod_unique, sweedler_comul_unique (with sweedler_isMatrixCounit) and addComul_unique; the module has no sorry and no axiom." },
  ],
});
