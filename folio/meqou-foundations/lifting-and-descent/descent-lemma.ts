import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:descent",
  examples: ["ex:descent-lemma-su2"],
  lean: { ref: "qou:QOU.descent_lemma_every_item", validation: "not_checked" },
  title: "Descent along the brane tower",
  tags: ["descent", "frobenius-hopf", "star-homomorphism"],
  uses: ["def:recursive-brane-tower"],
  proofs: ["prf:descent"],
  defines: ["descent"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.descent_lemma_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21232." },
    { kind: "status", date: "2026-12-27", body: "The isotypic clause is formalised in the category itself (module `MathlibExt.MatrixUnitsDivide`): `MathlibExt.dvd_of_end_biproduct` and `MathlibExt.isEmpty_end_biproduct`, for an object $X$ of a linear category over a nonzero commutative ring with $\\mathrm{End}(X)$ the scalars. `MathlibExt.dvd_of_ringHom` is the matrix form (any ring of coefficients at the source), and `MathlibExt.nonempty_iff_dvd` the converse. This supersedes the 2026-12-22 note where it says that $\\mathrm{End}(X^{\\oplus k}) \\cong M_k(K)$ is not formalised." },
    { kind: "status", date: "2026-12-22", body: "lean.ref moved to `QOU.tower_descentHom_surjective`: for every commutative Hopf algebra $A$ over a commutative ring the tower $A_{n+1} = T(A_n)$ is constructed (`TangentAlgebra.tower`, module `MathlibExt.TangentHopfAlgebra`) with $\\ell_n$, $r_n$ Hopf maps, and descent is a surjective algebra homomorphism on the commutant of $e_n$ at every level, with no hypothesis on the levels. `QOU.tower_descent_intertwines` is the equivariance at every level; since every level is commutative the adjoint action there is multiplication by the counit (`QOU.adEnd_of_comm`), so on the tower this is automatic, and the content is the noncommutative case `QOU.descentCompression_hopf_intertwines`. Endomorphisms are $R$-linear, as in the module realisation. This supersedes the 2026-11-22 caveat on Steps 1 to 3. Not formalised: the identification $\\mathrm{End}(X^{\\oplus k}) \\cong M_k(K)$ in the isotypic clause (Lean proves that there is no surjective algebra map $M_k(K) \\to M_j(K)$, by a dimension count where the text uses Wedderburn-Artin), and the identification $A_n = \\mathcal{O}(T^n G)$ with its semidirect product. Still not formalised: the clause at $n = 1$ that $(\\mathbf{C}, A_0, \\tau)$ is the original quantum observable universe (Lean has $A_0 = A$ as a commutative Hopf algebra, with no Frobenius form, vanishing condition or fibre functor), and the identification of the section algebras with the operator algebras (the functor tau)." },
    {
      kind: "caveat",
      date: "2026-11-22",
      body: "Lean (descent-lemma.lean) proves: descent is surjective and linear on End; a surjective algebra hom on the commutant of e_n; not multiplicative on all of End; no surjective algebra hom M_k(K) -> M_j(K) for 0<j<k; equivariance of r_n, l_n from their being Hopf morphisms, and the intertwining of the induced actions; the archimedean surjective *-homomorphism in a Hilbert-space model (l_n an isometry, r_n its adjoint). Not formalised: the jet object J1(A) and the claim that (C, A_{n-1}, tau) is again a QOU (proof Steps 1-3), and the identification of the section algebras Gamma(J1 S_n, SU_q(2)) with the operator algebras (the functor tau).",
      see: "docs/audits/2026-11-22-lean-audit-snapshot-gaps.md",
    },
  ],
});
