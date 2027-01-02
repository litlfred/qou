/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.PowerSeries.Order
import QOU.Nuclear.TetrahedronEdgeQWeylBridge

/-!
# Co-Located Complete Proof Bundle for `prop:tetrahedron-edge-q-weyl-bridge`

Strengthens the master package of
[`QOU.Nuclear.TetrahedronEdgeQWeylBridge`](../../quantum-observable-universe/lean/QOU/Nuclear/TetrahedronEdgeQWeylBridge.lean)
strictly over `[CommRing R]` (`0 ℝ`, `0 sorry`) so that every clause of Items 1–4 of
[`prop:tetrahedron-edge-q-weyl-bridge`](tetrahedron-edge-q-weyl-bridge.md) is proved inside
`tetrahedron_edge_q_weyl_bridge_complete`:

1. **Item 1 over arbitrary `R`-algebras `A`:** `Nonempty` shift-and-clock realization on
   `Module.End R (ℤ → R)`, and for **every** `R`-algebra `A` and `T : QWeylTetrahedron R A qHalf`,
   order-`3` cyclic triality preserving `ẑ' ẑ'' ẑ = ẑ'' ẑ ẑ' = -qHalf · 1_A`, left-unit relations
   `Â'_Δ = -ẑ Â_Δ`, `Â''_Δ = -(qHalf ẑ') Â'_Δ`, `Â_Δ = -ẑ'' Â''_Δ`, equality of the left ideals
   `A · Â_Δ = A · Â'_Δ = A · Â''_Δ`, left-module annihilator equivalence across every left
   `A`-module `M`, and `qHalf = 1` specialization `classical_triality_at_one`.
2. **Item 2 (both second-order and first-order jet equivalences):** `jet2_qweyl_iff_heisenberg`
   on `A[ε]/(ε³)` and `jet1_qweyl_iff_derivation` on `A[ε]/(ε²)`.
3. **Item 3 (with `seqZpp` applied directly to `bDeltaN` and `bDeltaInf`, plus `X ∂_X S_tet`):**
   `seqZinv ∘ seqZpp q = q • (seqZpp q ∘ seqZinv)`, explicit evaluation of `seqZpp q` on `bDeltaN N`
   and `bDeltaInf` over every `ℤ⟦q⟧`-recipient `(R, q : Rˣ)` (and concretely in
   `FractionRing (PowerSeries ℤ)` where `X` is invertible and `algebraMap` is injective), exact
   remainder `ahat_bDeltaN_eq_qPow_rem`, divisibility `qPow_dvd_ahat_bDeltaN`, formal limit
   `ahat_bDeltaInf_eq_zero`, and `eulerDeriv_tetBulkDilog` (`X ∂_X S_tet(X) = ln(1 - X)`).
4. **Item 4 (braiding, `m × n` Neumann–Zagier equivalence, and `m = n` adjugate/determinant
   symmetry):** `weylMonomial_braiding`, `glued_weylMonomials_commute_iff_isSymm`, and
   `clearedNahmForm_symm_of_commuting_glued_monomials` (`(det B) • (-(adj B) A)` symmetric).

-- Ref: [leitner2026] prop:tetrahedron-edge-q-weyl-bridge — content block
-/

set_option autoImplicit false

namespace QOU.Nuclear.TetrahedronEdgeQWeylBridge

open PowerSeries
open QOU.QBeta.TetBlockFactorisation
open QOU.Archimedean.TetraplecticNahmQuadraticClassification

/-- Direct action of `seqZpp q` (`x ↦ q⁻¹ x`) on mapped `bDeltaN N` and `bDeltaInf` whenever
`φ : PowerSeries ℤ →+* R` sends `X ↦ (q : R)`. -/
theorem seqZpp_ahat_on_mapped_blocks
    {R : Type*} [CommRing R] (q : Rˣ) (φ : PowerSeries ℤ →+* R) (hφ : φ X = (q : R)) :
    let BN := fun N n => φ (bDeltaN N n)
    let PN := fun N n => φ (pN N n)
    let BInf := fun n => φ (bDeltaInf n)
    (∀ N n : ℕ,
      seqZpp q (BN N) n = PN N n ∧
      (seqZpp q (BN N) + seqZinv (BN N) - BN N) n = (q : R) ^ N * seqZinv (PN N) n) ∧
    (∀ n : ℕ,
      seqZpp q BInf n = φ (T n) ∧
      (seqZpp q BInf + seqZinv BInf - BInf) n = 0) := by
  intro BN PN BInf
  have hcancel : ∀ n : ℕ, ((q⁻¹ : Rˣ) : R) ^ n * (q : R) ^ n = 1 := by
    intro n
    rw [← mul_pow, Units.inv_mul, one_pow]
  have hZinv_map : ∀ (F : ℕ → PowerSeries ℤ) (n : ℕ),
      seqZinv (fun k => φ (F k)) n = φ (seqZinv F n) := by
    rintro F (_ | m) <;> simp [seqZinv]
  refine ⟨?_, ?_⟩
  · intro N n
    have hzpp : seqZpp q (BN N) n = PN N n := by
      change ((q⁻¹ : Rˣ) : R) ^ n * φ (X ^ n * pN N n) = φ (pN N n)
      rw [map_mul, map_pow, hφ, ← mul_assoc, hcancel n, one_mul]
    refine ⟨hzpp, ?_⟩
    change seqZpp q (BN N) n + seqZinv (BN N) n - BN N n = (q : R) ^ N * seqZinv (PN N) n
    rw [hzpp, hZinv_map, hZinv_map]
    have hrem := congrArg φ (ahat_bDeltaN_eq_qPow_rem N n)
    simpa [PN, BN, map_sub, map_add, map_mul, map_pow, hφ] using hrem
  · intro n
    have hzpp : seqZpp q BInf n = φ (T n) := by
      change ((q⁻¹ : Rˣ) : R) ^ n * φ (X ^ n * T n) = φ (T n)
      rw [map_mul, map_pow, hφ, ← mul_assoc, hcancel n, one_mul]
    refine ⟨hzpp, ?_⟩
    change seqZpp q BInf n + seqZinv BInf n - BInf n = 0
    rw [hzpp, hZinv_map]
    have h0 := congrArg φ (ahat_bDeltaInf_eq_zero n)
    simpa [BInf, map_sub, map_add, map_zero] using h0

/-- In `FractionRing (PowerSeries ℤ)`, `algebraMap (PowerSeries ℤ) (FractionRing (PowerSeries ℤ))`
is injective and sends `X` to an invertible element `q : Rˣ`, realizing `seqZpp q` faithfully on
`ℤ⟦q⟧`. -/
theorem exists_injective_laurent_recipient_for_blocks :
    ∃ (K : Type) (_ : CommRing K) (q : Kˣ) (φ : PowerSeries ℤ →+* K),
      Function.Injective φ ∧ φ X = (q : K) := by
  let K := FractionRing (PowerSeries ℤ)
  have hinj : Function.Injective (algebraMap (PowerSeries ℤ) K) :=
    IsFractionRing.injective (PowerSeries ℤ) K
  have hX0 : (X : PowerSeries ℤ) ≠ 0 := PowerSeries.X_ne_zero
  have hφX0 : algebraMap (PowerSeries ℤ) K X ≠ 0 :=
    fun h => hX0 (hinj (by rw [h, map_zero]))
  exact ⟨K, inferInstance, Units.mk0 (algebraMap (PowerSeries ℤ) K X) hφX0,
    algebraMap (PowerSeries ℤ) K, hinj, rfl⟩

/-- **Complete Master Theorem for `prop:tetrahedron-edge-q-weyl-bridge`.** -/
theorem tetrahedron_edge_q_weyl_bridge_complete :
    -- Item 1: non-vacuity on End_R(ℤ → R) + Z₃ triality & Â-ideal on arbitrary R-algebras A
    type_of% qweyl_tetrahedron_item1_complete ∧
    -- Item 2: both second-order Jet2 Heisenberg shadow and first-order Jet1 derivation shadow
    (∀ (R : Type) [CommRing R] (A : Type) [Ring A] [Algebra R A],
      (∀ (Z Z' Z₂ Z'₂ : A) (q₁ ħ : R),
        ((⟨1, Z, Z₂⟩ : Jet2 A) * ⟨1, Z', Z'₂⟩ =
          (⟨1, algebraMap R A q₁, algebraMap R A ħ⟩ : Jet2 A) *
            (⟨1, Z', Z'₂⟩ * ⟨1, Z, Z₂⟩) ↔
          algebraMap R A q₁ = 0 ∧ Z * Z' - Z' * Z = algebraMap R A ħ)) ∧
      (∀ (z Z' : A) (ħ : R),
        ((⟨z, 0⟩ : Jet1 A) * ⟨1, Z'⟩ =
          (⟨1, algebraMap R A ħ⟩ : Jet1 A) * ⟨1, Z'⟩ * ⟨z, 0⟩ ↔
          z * Z' - Z' * z = ħ • z))) ∧
    -- Item 3: seqZpp q commutation, direct seqZpp q action on bDeltaN & bDeltaInf, and X ∂_X S_tet
    ((∀ (R : Type) [CommRing R] (q : Rˣ),
        seqZinv.comp (seqZpp q) = (q : R) • ((seqZpp q).comp seqZinv)) ∧
      (∃ (K : Type) (_ : CommRing K) (q : Kˣ) (φ : PowerSeries ℤ →+* K),
        Function.Injective φ ∧ φ X = (q : K)) ∧
      (∀ (R : Type) [CommRing R] (q : Rˣ) (φ : PowerSeries ℤ →+* R), φ X = (q : R) →
        (∀ N n : ℕ,
          seqZpp q (fun k => φ (bDeltaN N k)) n = φ (pN N n) ∧
          (seqZpp q (fun k => φ (bDeltaN N k)) + seqZinv (fun k => φ (bDeltaN N k)) -
            (fun k => φ (bDeltaN N k))) n =
            (q : R) ^ N * seqZinv (fun k => φ (pN N k)) n) ∧
        (∀ n : ℕ,
          seqZpp q (fun k => φ (bDeltaInf k)) n = φ (T n) ∧
          (seqZpp q (fun k => φ (bDeltaInf k)) + seqZinv (fun k => φ (bDeltaInf k)) -
            (fun k => φ (bDeltaInf k))) n = 0)) ∧
      (∀ N n : ℕ,
        pN N n + seqZinv (bDeltaN N) n - bDeltaN N n = X ^ N * seqZinv (pN N) n ∧
        (X : PowerSeries ℤ) ^ N ∣ (pN N n + seqZinv (bDeltaN N) n - bDeltaN N n)) ∧
      (∀ n : ℕ, T n + seqZinv bDeltaInf n - bDeltaInf n = 0) ∧
      (∀ (R : Type) [CommRing R] [Algebra ℚ R],
        X * d⁄dX (tetBulkDilog R) = tetBoundaryLog R)) ∧
    -- Item 4: Weyl monomial braiding, m × n Neumann–Zagier gluing, and m = n adjugate corollary
    type_of% neumann_zagier_gluing_and_nahm_symmetry_complete := by
  refine ⟨qweyl_tetrahedron_item1_complete, ?_, ?_, neumann_zagier_gluing_and_nahm_symmetry_complete⟩
  · intro R _ A _ _
    exact ⟨fun Z Z' Z₂ Z'₂ q₁ ħ => jet2_qweyl_iff_heisenberg Z Z' Z₂ Z'₂ q₁ ħ,
      fun z Z' ħ => jet1_qweyl_iff_derivation z Z' ħ⟩
  · refine ⟨fun _ _ q => seqZinv_comp_seqZpp q,
      exists_injective_laurent_recipient_for_blocks,
      fun _ _ q φ hφ => seqZpp_ahat_on_mapped_blocks q φ hφ,
      fun N n => ⟨ahat_bDeltaN_eq_qPow_rem N n, qPow_dvd_ahat_bDeltaN N n⟩,
      ahat_bDeltaInf_eq_zero,
      eulerDeriv_tetBulkDilog⟩

end QOU.Nuclear.TetrahedronEdgeQWeylBridge
