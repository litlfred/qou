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

/-- **Full bridge theorem (`prop:q-tetrahedron-algebra-leonard-hinge-bridge`, every bullet).**

Strengthens `q_tetrahedron_algebra_leonard_hinge_bridge` to the whole statement:

1. the generator/edge count, `[S₄ : D₄] = 3` and the coset–hinge-axis bijection;
2. for **every** cyclic equitable triple `(x, y, z)` in **every** `R`-algebra: the
   commutator law `[x, y] = q h_A (1 − x y)`, the double commutator
   `[y, [x, z]] = h_A² (x − z)`, and centrality of the face Casimir
   `Υ = q x + q⁻¹ y + q z − q x y z`;
3. for **every** `⊠_q`-representation and every hinge `i`, the butterfly restriction
   is a five-edge `U_q(L(𝔰𝔩₂))` representation on the generators
   `(x_{i+2,i}, x_{i,i+2}, x_{i,i+1}, x_{i+1,i+2}, x_{i+2,i+3}, x_{i+3,i})`, which touch
   five of the six edges and omit `{i+1, i+3}`;
4. the explicit `2 × 2` matrices `V₁(t)` form a `⊠_q`-representation and satisfy
   `t h_A (x₀₁ − x₂₃) = [x₃₀, x₁₂]`;
5. (i) on the bar-even locus `θ_m = ½(q^m + q^{−m})` the Chebyshev overlap
   polynomials are `p_n(θ_m) = ½(q^{nm} + q^{−nm}) = p_m(θ_n)` for all `n, m`;
   (ii) for any tridiagonal data with row-sum normalisation and the cross-ratio
   identity, `p_n(θ_m) = p*_m(θ*_n)` for `n, m ∈ {0, 1}`.

Item 5(ii) is stated for arbitrary tridiagonal data under the three displayed
hypotheses; it does not construct the rank-2 Leonard pair `(A, B)` on `V₁(t)`. -/
theorem q_tetrahedron_algebra_leonard_hinge_bridge_full
    {R : Type*} [CommRing R] (q t u inv2 : Rˣ)
    (hu : (1 - (t : R)) * (u : R) = 1)
    (h2 : (2 : R) * (inv2 : R) = 1) :
    -- (1) combinatorics
    (((Finset.univ : Finset (Fin 4 × Fin 4)).filter (fun p => IsStdGenPair p.1 p.2)).card = 8 ∧
      ((Finset.univ : Finset (Sym2 (Fin 4))).filter (fun e => ¬e.IsDiag)).card = 6 ∧
      D4TetSubgroup.index = 3 ∧ Function.Bijective cosetToHingeAxis) ∧
    -- (2) face algebra in every R-algebra
    (∀ (A : Type) [Ring A] [Algebra R A] (x y z : A),
      EquitablePair R q x y → EquitablePair R q y z → EquitablePair R q z x →
        x * y - y * x = ((q : R) * qH q) • (1 - x * y) ∧
        y * (x * z - z * x) - (x * z - z * x) * y = (qH q ^ 2) • (x - z) ∧
        equitableCasimir q x y z * x = x * equitableCasimir q x y z ∧
        equitableCasimir q x y z * y = y * equitableCasimir q x y z ∧
        equitableCasimir q x y z * z = z * equitableCasimir q x y z) ∧
    -- (3) five-edge hinge-fold restriction of every representation
    (∀ (A : Type) [Ring A] [Algebra R A] (rep : QTetAlgebraRep R A q) (i : Fin 4),
      let L := rep.restrictToButterflyLoop i
      (L.x₀ = rep.x (i + 2) i ∧ L.x₁ = rep.x i (i + 2) ∧ L.y₀ = rep.x i (i + 1) ∧
        L.z₀ = rep.x (i + 1) (i + 2) ∧ L.y₁ = rep.x (i + 2) (i + 3) ∧
        L.z₁ = rep.x (i + 3) i) ∧
      ({s(i, i + 2), s(i, i + 1), s(i + 1, i + 2), s(i + 2, i + 3), s(i + 3, i)} :
          Finset (Sym2 (Fin 4))).card = 5 ∧
      s(i + 1, i + 3) ∉
        ({s(i, i + 2), s(i, i + 1), s(i + 1, i + 2), s(i + 2, i + 3), s(i + 3, i)} :
          Finset (Sym2 (Fin 4)))) ∧
    -- (4) the evaluation module V₁(t)
    (∃ rep : QTetAlgebraRep R (Matrix (Fin 2) (Fin 2) R) q, rep.x = evalModV1Mat q t u) ∧
    (((t : R) * qH q) • (evalModV1Mat q t u 0 1 - evalModV1Mat q t u 2 3) =
      evalModV1Mat q t u 3 0 * evalModV1Mat q t u 1 2 -
        evalModV1Mat q t u 1 2 * evalModV1Mat q t u 3 0) ∧
    -- (5)(i) Chebyshev overlap closed form and self-duality
    (∀ n m : ℕ,
      overlapColumn (chebA inv2) chebB (chebC inv2) (chebTheta q inv2 m) n =
          (inv2 : R) * ((q : R) ^ (n * m) + ((q⁻¹ : Rˣ) : R) ^ (n * m)) ∧
        overlapColumn (chebA inv2) chebB (chebC inv2) (chebTheta q inv2 m) n =
          overlapColumn (chebA inv2) chebB (chebC inv2) (chebTheta q inv2 n) m) ∧
    -- (5)(ii) finite rank-2 overlap self-duality
    (∀ (a dualA : ℕ → Rˣ) (b c dualB dualC θ θstar : ℕ → R),
      θ 0 - b 0 = (a 0 : R) → θstar 0 - dualB 0 = (dualA 0 : R) →
      (dualA 0 : R) * (θ 1 - b 0) = (a 0 : R) * (θstar 1 - dualB 0) →
      ∀ n m : Fin 2,
        overlapColumn a b c (θ m.val) n.val =
          overlapColumn dualA dualB dualC (θstar n.val) m.val) := by
  refine ⟨⟨stdGenPairs_and_K4_edges_card.1, stdGenPairs_and_K4_edges_card.2.1,
      d4_index_three_and_hinge_coset_bijection.2.2.1,
      d4_index_three_and_hinge_coset_bijection.2.2.2.2.2.2.2.2⟩,
    ?_, ?_, ⟨evalModV1 q t u hu, rfl⟩, (evalModV1_commutator_identity q t u).1, ?_,
    fun a dualA b c dualB dualC θ θstar ha hd hc =>
      finite_d1_leonard_overlap_duality a dualA b c dualB dualC θ θstar ha hd hc⟩
  · intro A _ _ x y z hxy hyz hzx
    obtain ⟨hc1, hc2, hc3⟩ := equitableCasimir_commutes q hxy hyz hzx
    exact ⟨(equitablePair_commutator_and_face_loop q hxy hyz hzx).2.1,
      (equitableFace_dolan_grady_double_comm q hxy hyz).2.2, hc1, hc2, hc3⟩
  · intro A _ _ rep i
    exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, butterflyLoop_uses_five_of_six_edges i⟩
  · intro n m
    refine ⟨chebyshev_overlapColumn_closed_form q inv2 h2 n m, ?_⟩
    rw [chebyshev_overlapColumn_closed_form q inv2 h2 n m,
      chebyshev_overlapColumn_closed_form q inv2 h2 m n, Nat.mul_comm]

end QOU.MassEndomorphism
