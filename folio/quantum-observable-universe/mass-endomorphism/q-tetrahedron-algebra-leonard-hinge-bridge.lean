/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.MassTheory.QTetrahedronAlgebraBridge

/-!
# Ito–Terwilliger $q$-Tetrahedron Algebra ($\boxtimes_q$), Five-Edge Hinge Restriction, and Leonard Duality

Co-located block Lean file for `prop:q-tetrahedron-algebra-leonard-hinge-bridge`
(`0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, pure `[CommRing R]`).

Packages the algebraic bridge proved in `QOU.MassTheory.QTetrahedronAlgebraBridge`:
1. Eight standard generators `{x_{ij} | j - i ∈ {1, 2}}` covering all six undirected edges of `QTet.graph`;
2. Dihedral symmetry subgroup `D₄ ≤ S₄` (`|S₄| = 24`, `|D₄| = 8`, `[S₄ : D₄] = 3`) in bijection with the
   three opposite-edge $q$-Onsager hinge axes of `K₄`;
3. Equitable face Casimir centrality (`equitableCasimir_commutes`) and five-of-six edge hinge-fold
   restriction (`QTetAlgebraRep.restrictToButterflyLoop`, `butterflyLoop_uses_five_of_six_edges`)
   to the equitable presentation of $U_q(L(\mathfrak{sl}_2))$;
4. Explicit spin-$1/2$ ($d = 1$, $2 \times 2$) Ito–Rosengren–Terwilliger evaluation module `evalModV1`
   satisfying all $\boxtimes_q$ relations and evaluation-parameter commutator identities over `[CommRing R]`;
5. Unconditional `[CommRing R]` witnesses of Leonard overlap self-duality: `chebyshevCoshLeonardDuality`
   instantiating `ChannelLeonardDuality` on the bar-even Laurent `cosh` locus `θ_m = (1/2)(q^m + q⁻ᵐ)`,
   together with finite rank-2 ($d = 1$) $q$-Racah overlap self-duality `finite_d1_leonard_overlap_duality`.
-/

set_option autoImplicit false

namespace QOU.MassEndomorphism

open QOU.MassTheory.QTetrahedronAlgebra

/-- **Master Bridge Theorem (`prop:q-tetrahedron-algebra-leonard-hinge-bridge`, `[CommRing R]`).**
Unifies the standard generator/edge combinatorics of $\boxtimes_q$, the index-3 coset bijection
`S₄ ⧸ D₄ ≃ Fin 3` onto the three opposite-edge hinge axes of `K₄`, the five-of-six edge butterfly
restriction to $U_q(L(\mathfrak{sl}_2))$, the explicit $2 \times 2$ evaluation module $\mathbf{V}_1(t)$,
and the bar-even Chebyshev/`cosh` instance of `ChannelLeonardDuality`. -/
theorem q_tetrahedron_algebra_leonard_hinge_bridge
    {R : Type*} [CommRing R] (q t u inv2 : Rˣ)
    (hu : (1 - (t : R)) * (u : R) = 1)
    (h2 : (2 : R) * (inv2 : R) = 1) :
    -- (1) 8 standard generators covering 6 undirected edges of K₄:
    ((Finset.univ : Finset (Fin 4 × Fin 4)).filter (fun p => IsStdGenPair p.1 p.2)).card = 8 ∧
    ((Finset.univ : Finset (Sym2 (Fin 4))).filter (fun e => ¬e.IsDiag)).card = 6 ∧
    -- (2) [S₄ : D₄] = 3 and coset bijection with the 3 opposite-edge hinge axes:
    D4TetSubgroup.index = 3 ∧
    Function.Bijective cosetToHingeAxis ∧
    -- (3) 5-of-6 edge hinge-fold restriction to U_q(L(sl₂)) & explicit V₁(t) representation:
    (∀ i : Fin 4,
      ({s(i, i + 2), s(i, i + 1), s(i + 1, i + 2), s(i + 2, i + 3), s(i + 3, i)} :
        Finset (Sym2 (Fin 4))).card = 5 ∧
      s(i + 1, i + 3) ∉
        ({s(i, i + 2), s(i, i + 1), s(i + 1, i + 2), s(i + 2, i + 3), s(i + 3, i)} :
          Finset (Sym2 (Fin 4)))) ∧
    Nonempty (UqLoopSl2EquitableRep R (Matrix (Fin 2) (Fin 2) R) q) ∧
    -- (4) Evaluation-parameter commutator law on V₁(t):
    (((t : R) * qH q) • (evalModV1Mat q t u 0 1 - evalModV1Mat q t u 2 3) =
      evalModV1Mat q t u 3 0 * evalModV1Mat q t u 1 2 -
        evalModV1Mat q t u 1 2 * evalModV1Mat q t u 3 0) ∧
    -- (5) Explicit ChannelLeonardDuality witness on the bar-even Laurent cosh locus:
    Nonempty (ChannelLeonardDuality (chebA inv2) chebB (chebC inv2) (chebTheta q inv2)) := by
  refine ⟨stdGenPairs_and_K4_edges_card.1,
    stdGenPairs_and_K4_edges_card.2.1,
    d4_index_three_and_hinge_coset_bijection.2.2.1,
    d4_index_three_and_hinge_coset_bijection.2.2.2.2.2.2.2.2,
    butterflyLoop_uses_five_of_six_edges,
    ⟨(evalModV1 q t u hu).restrictToButterflyLoop 0⟩,
    (evalModV1_commutator_identity q t u).1,
    ⟨chebyshevCoshLeonardDuality q inv2 h2⟩⟩

end QOU.MassEndomorphism
