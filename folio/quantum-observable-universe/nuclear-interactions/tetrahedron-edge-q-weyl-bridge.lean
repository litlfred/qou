import QOU.Nuclear.TetrahedronEdgeQWeylBridge

/-!
Sibling Lean file for [`prop:tetrahedron-edge-q-weyl-bridge`](tetrahedron-edge-q-weyl-bridge.md).

The canonical declarations — `QWeylTetrahedron`, `trialityEquiv`,
`ahatOp'_eq_neg_z_mul_ahatOp`, `jet2_qweyl_iff_heisenberg`, `seqZinv_comp_seqZpp`,
`qPow_dvd_ahat_bDeltaN`, `ahat_bDeltaInf_eq_zero`, `eulerDeriv_tetBulkDilog`,
`weylMonomial_braiding`, `glued_weylMonomials_commute_iff_isSymm`, and
`tetrahedron_edge_q_weyl_bridge_package` — live in
[`QOU.Nuclear.TetrahedronEdgeQWeylBridge`](../lean/QOU/Nuclear/TetrahedronEdgeQWeylBridge.lean),
`lean.ref` is `qou:QOU.Nuclear.TetrahedronEdgeQWeylBridgeBlock.tetrahedron_edge_q_weyl_bridge_full` below.

-- Ref: [leitner2026] prop:tetrahedron-edge-q-weyl-bridge — content block
-/

set_option autoImplicit false

namespace QOU.Nuclear.TetrahedronEdgeQWeylBridgeBlock

open PowerSeries Matrix
open QOU.QBeta.TetBlockFactorisation
open QOU.Archimedean.TetraplecticNahmQuadraticClassification
open QOU.Nuclear.TetrahedronEdgeQWeylBridge

/-- **`prop:tetrahedron-edge-q-weyl-bridge`, all four items, item 1 for an arbitrary `R`-algebra.**
Unlike `tetrahedron_edge_q_weyl_bridge_package` (which states item 1 only on
`Module.End R (ℤ → R)` and omits the first-order jet, the Euler identity, the braiding law and the
`adj B` corollary), this statement covers every claim of the proposition:

1. every `q`-Weyl datum in any `R`-algebra `A` has order-3 rotation, the three left-unit
   `Â`-identities, identical annihilated states in every left `A`-module, and the classical
   triality at `qHalf = 1`; the shift/clock datum exists on `End_R(ℤ → R)`;
2. the second-order jet criterion `q₁ = 0 ∧ [Z, Z'] = ħ` and the first-order criterion
   `[z, Z'] = ħ z`;
3. the `q`-shift relation, the `q^N`-divisibility of the finite tetrahedral block remainder, the
   vanishing on the infinite block, and `X · d/dX S_tet = ln(1 − X)` over a `ℚ`-algebra;
4. the Neumann–Zagier braiding law, the commuting-edge ⇔ `A Bᵀ` symmetric criterion for
   torsion-free `q`, and symmetry of `det B • (−adj B · A)` in the square case. -/
theorem tetrahedron_edge_q_weyl_bridge_full :
    -- item 1
    (∀ (R : Type) [CommRing R] (A : Type) [Ring A] [Algebra R A] (qHalf : Rˣ)
        (T : QWeylTetrahedron R A qHalf),
        T.rotate.rotate.rotate = T ∧
        T.ahatOp' = -(T.z : A) * T.ahatOp ∧
        T.ahatOp'' = - ((qHalf : R) • (T.zp : A)) * T.ahatOp' ∧
        T.ahatOp = -(T.zpp : A) * T.ahatOp'' ∧
        (∀ (M : Type) [AddCommGroup M] [Module A M] (B : M),
          (T.ahatOp • B = 0 ↔ T.ahatOp' • B = 0) ∧ (T.ahatOp' • B = 0 ↔ T.ahatOp'' • B = 0))) ∧
    (∀ (R : Type) [CommRing R] (A : Type) [Ring A] [Algebra R A] (T : QWeylTetrahedron R A 1),
        T.ahatOp' = (T.z : A) + ↑T.zp⁻¹ - 1 ∧ T.ahatOp'' = (T.zp : A) + ↑T.zpp⁻¹ - 1) ∧
    (∀ (R : Type) [CommRing R] (qHalf : Rˣ),
        Nonempty (QWeylTetrahedron R (Module.End R (ℤ → R)) qHalf)) ∧
    -- item 2
    (∀ (R : Type) [CommRing R] (A : Type) [Ring A] [Algebra R A] (Z Z' Z₂ Z'₂ : A) (q₁ ħ : R),
      ((⟨1, Z, Z₂⟩ : Jet2 A) * ⟨1, Z', Z'₂⟩ =
        (⟨1, algebraMap R A q₁, algebraMap R A ħ⟩ : Jet2 A) * (⟨1, Z', Z'₂⟩ * ⟨1, Z, Z₂⟩) ↔
        algebraMap R A q₁ = 0 ∧ Z * Z' - Z' * Z = algebraMap R A ħ)) ∧
    (∀ (R : Type) [CommRing R] (A : Type) [Ring A] [Algebra R A] (z Z' : A) (ħ : R),
      ((⟨z, 0⟩ : Jet1 A) * ⟨1, Z'⟩ = (⟨1, algebraMap R A ħ⟩ : Jet1 A) * ⟨1, Z'⟩ * ⟨z, 0⟩ ↔
        z * Z' - Z' * z = ħ • z)) ∧
    -- item 3
    ((∀ (R : Type) [CommRing R] (q : Rˣ),
        seqZinv.comp (seqZpp q) = (q : R) • ((seqZpp q).comp seqZinv)) ∧
      (∀ N n : ℕ, (X : PowerSeries ℤ) ^ N ∣ (pN N n + seqZinv (bDeltaN N) n - bDeltaN N n)) ∧
      (∀ n : ℕ, T n + seqZinv bDeltaInf n - bDeltaInf n = 0) ∧
      (∀ (R : Type) [CommRing R] [Algebra ℚ R],
        X * d⁄dX R (tetBulkDilog R) = tetBoundaryLog R)) ∧
    -- item 4
    ((∀ (n : ℕ) (R : Type) [CommRing R] (q : Rˣ) (a b a' b' : Fin n → ℤ),
        weylMonomial q a b * weylMonomial q a' b' =
          ((q ^ sympPair a b a' b' : Rˣ) : R) • (weylMonomial q a' b' * weylMonomial q a b)) ∧
      (∀ (m n : ℕ) (R : Type) [CommRing R] [Nontrivial R] (q : Rˣ),
        (∀ d : ℤ, q ^ d = 1 → d = 0) →
        ∀ (A B : Matrix (Fin m) (Fin n) ℤ),
          ((∀ i k, weylMonomial q (A i) (B i) * weylMonomial q (A k) (B k) =
            weylMonomial q (A k) (B k) * weylMonomial q (A i) (B i)) ↔ (A * Bᵀ).IsSymm)) ∧
      (∀ (n : ℕ) (R : Type) [CommRing R] [Nontrivial R] (q : Rˣ),
        (∀ d : ℤ, q ^ d = 1 → d = 0) →
        ∀ (A B : Matrix (Fin n) (Fin n) ℤ),
          (∀ i k, weylMonomial q (A i) (B i) * weylMonomial q (A k) (B k) =
            weylMonomial q (A k) (B k) * weylMonomial q (A i) (B i)) →
          (B.det • clearedNahmForm A B).IsSymm)) :=
  ⟨fun _ _ _ _ _ _ T => ⟨T.rotate_three, T.ahatOp'_eq_neg_z_mul_ahatOp,
      T.ahatOp''_eq_neg_qHalf_zp_mul_ahatOp', T.ahatOp_eq_neg_zpp_mul_ahatOp'',
      fun _ _ _ B => T.ahatOp_smul_eq_zero_iff B⟩,
    fun _ _ _ _ _ T => T.classical_triality_at_one,
    fun R _ qHalf => nonempty_qWeylTetrahedron R qHalf,
    fun _ _ _ _ _ Z Z' Z₂ Z'₂ q₁ ħ => jet2_qweyl_iff_heisenberg Z Z' Z₂ Z'₂ q₁ ħ,
    fun _ _ _ _ _ z Z' ħ => jet1_qweyl_iff_derivation z Z' ħ,
    ⟨fun _ _ q => seqZinv_comp_seqZpp q, qPow_dvd_ahat_bDeltaN, ahat_bDeltaInf_eq_zero,
      fun R _ _ => eulerDeriv_tetBulkDilog R⟩,
    ⟨fun _ _ _ q a b a' b' => weylMonomial_braiding q a b a' b',
      fun _ _ _ _ _ _ hq A B => glued_weylMonomials_commute_iff_isSymm hq A B,
      fun _ _ _ _ _ hq _ _ hcomm => clearedNahmForm_symm_of_commuting_glued_monomials hq hcomm⟩⟩

end QOU.Nuclear.TetrahedronEdgeQWeylBridgeBlock
