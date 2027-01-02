import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-little-q-jacobi-basis",
  title: "The little q-Jacobi polynomials are an orthogonal eigenbasis of the Cartan block of O_q(SU(2))",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.little_q_jacobi_basis_statement" },
  uses: ["prop:quantum-peter-weyl", "prop:quantum-peter-weyl-casimir", "meqou-foundations:prop:oq-su2-haar-functional"],
  cites: ["koornwinder1989", "klimyk-schmudgen1997"],
  tags: ["quantum-su2", "little-q-jacobi", "haar-state", "spectral-theory"],
  proofs: ["prf:oq-su2-little-q-jacobi-basis"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-gr5j`. Lean, sorry-free, over any integral domain with every 1 − q^{2(m+1)} a unit: `CompactQuantumMetrics/OqSU2BudgetLittleQJacobi.lean` (`lap_zeta_pow`, `haarState_poly_lap_symm`, `haarState_eigen_orthogonal`) and `OqSU2LittleQJacobiBasis.lean` (`lam_injective_of_not_root`, `charPoly_annihilates`, `Lp_jacobiPoly`, `coeff_jacobiPoly`, `jacobiPoly_span`, `haarState_jacobiPoly_orthogonal`, `haarState_jacobiPoly_sq_isUnit`); bundled as `little_q_jacobi_basis_statement` in `OqSU2LittleQJacobiStatements.lean`. The owner asked (2026-11-27, q-Bessel dictionary thread) for a proof that the sphere harmonics are exhaustive; this is it on the Cartan block.",
    },
  ],
});
