import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:uq-sl2-bialgebra",
  title: "The bialgebra $\\mathcal{U}_q(\\mathfrak{su}(2))$ and the uniqueness of its coproduct",
  lean: { ref: "qou:QOU.UqSl2.uq_sl2_bialgebra",
    validation: "not_checked",
  },
  uses: ["prop:q-casimir-exists"],
  proofs: ["prf:uq-sl2-bialgebra"],
  tags: ["quantum-group", "bialgebra", "coproduct", "matrix-coefficients"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-crqg. lean.ref now names one theorem that states every item, in lean/CompactQuantumMetrics/UqSl2Statements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/UqSl2Bialgebra.lean (bean qou-658f, owner's tap 2026-12-25 \"Only the U_q(sl2) pair first\"). Part 1 is instBialgebra, part 2 is comul_unique; the module has no sorry and no axiom." },
  ],
});
