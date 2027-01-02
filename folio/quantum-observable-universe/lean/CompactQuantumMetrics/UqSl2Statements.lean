/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.LiftingDescent.UqSl2Center

/-!
# The bialgebra `U_{q,c}` and its normal form: the full statements

`uq_sl2_bialgebra` and `uq_sl2_normal_form` state every item of the pages of the same names.
-/

set_option autoImplicit false

namespace QOU.UqSl2

open scoped TensorProduct LaurentPolynomial
open Polynomial GWA _root_.Coproduct
open LaurentPolynomial (T)

/-- **The bialgebra `U_{q,c}`.** The relations of the generators, and the universal property of the
presentation. (1) The coproduct and the counit on the generators; they are the structure maps of a
bialgebra. (2) The coproduct is the only algebra map for which the entries of the block matrix with
blocks `((1, E), (0, K))` and `((K⁻¹, F), (0, 1))` are matrix coefficients. -/
theorem uq_sl2_bialgebra {R : Type*} [CommRing R] (q : Rˣ) (c : R) :
    ((K q c * Kinv q c = 1 ∧ Kinv q c * K q c = 1 ∧
        K q c * E q c = ((q ^ 2 : Rˣ) : R) • (E q c * K q c) ∧
        K q c * F q c = (((q ^ 2)⁻¹ : Rˣ) : R) • (F q c * K q c) ∧
        E q c * F q c - F q c * E q c = c • (K q c - Kinv q c)) ∧
      ∀ {B : Type*} [Ring B] [Algebra R B] (e f k k' : B), k * k' = 1 → k' * k = 1 →
        k * e = ((q ^ 2 : Rˣ) : R) • (e * k) → k * f = (((q ^ 2)⁻¹ : Rˣ) : R) • (f * k) →
        e * f - f * e = c • (k - k') →
        ∃! φ : Uq q c →ₐ[R] B, φ (E q c) = e ∧ φ (F q c) = f ∧ φ (K q c) = k ∧ φ (Kinv q c) = k') ∧
    ((Coalgebra.comul (R := R) (E q c) = E q c ⊗ₜ[R] K q c + 1 ⊗ₜ E q c ∧
        Coalgebra.comul (R := R) (F q c) = F q c ⊗ₜ[R] 1 + Kinv q c ⊗ₜ F q c ∧
        Coalgebra.comul (R := R) (K q c) = K q c ⊗ₜ[R] K q c ∧
        Coalgebra.comul (R := R) (Kinv q c) = Kinv q c ⊗ₜ[R] Kinv q c) ∧
      Coalgebra.counit (R := R) (E q c) = 0 ∧ Coalgebra.counit (R := R) (F q c) = 0 ∧
      Coalgebra.counit (R := R) (K q c) = 1 ∧ Coalgebra.counit (R := R) (Kinv q c) = 1) ∧
    ∀ Δ : Uq q c →ₐ[R] Uq q c ⊗[R] Uq q c,
      (∀ i j, Δ (uqMatrix q c i j) = ∑ k, uqMatrix q c i k ⊗ₜ[R] uqMatrix q c k j) ↔
        Δ = Bialgebra.comulAlgHom R (Uq q c) := by
  refine ⟨⟨⟨K_Kinv q c, Kinv_K q c, K_E q c, K_F q c, sub_eq_iff_eq_add'.2 (E_F q c)⟩,
    fun e f k k' h1 h2 h3 h4 h5 => ⟨lift q c e f k k' h1 h2 h3 h4 (sub_eq_iff_eq_add'.1 h5),
      ⟨by simp, by simp, by simp, by simp⟩, fun ψ h => hom_ext q c ?_ ?_ ?_ ?_⟩⟩,
    ⟨⟨comul_E q c, comul_F q c, comul_K q c, comul_Kinv q c⟩,
      counit_E q c, counit_F q c, counit_K q c, counit_Kinv q c⟩, fun Δ => ?_⟩
  · rw [h.1, lift_E]
  · rw [h.2.1, lift_F]
  · rw [h.2.2.1, lift_K]
  · rw [h.2.2.2, lift_Kinv]
  · rw [← isMatrixCoproduct_iff]
    exact ⟨comul_unique q c, fun h => h ▸ comul_isMatrixCoproduct q c⟩

/-- **The normal form of `U_{q,c}`.** (1) The algebra map from `R[K^{±1}][ω]` with `ω ↦ F E` is
injective. (2) Every element is in exactly one way a finite sum `∑ x_j W_j`, where `W_j = E^j` and
`W_{-j} = F^j` for `j ≥ 0`. -/
theorem uq_sl2_normal_form {R : Type*} [CommRing R] (q : Rˣ) (c : R) :
    (cartan q c (C (T 1)) = K q c ∧ cartan q c (C (T (-1))) = Kinv q c ∧ cartan q c X = F q c * E q c ∧
      Function.Injective (cartan q c)) ∧
    (∀ j : ℕ, word (E q c) (F q c) (j : ℤ) = E q c ^ j ∧ word (E q c) (F q c) (-(j : ℤ)) = F q c ^ j) ∧
    ∀ u : Uq q c, ∃! f : ℤ →₀ R[T;T⁻¹][X], (f.sum fun j x => cartan q c x * word (E q c) (F q c) j) = u :=
  ⟨⟨by rw [cartan_C, cartanK_T_one], by rw [cartan_C, cartanK_T_neg_one], cartan_X q c, cartan_injective q c⟩,
    fun j => ⟨by rw [word_of_nonneg _ _ (Int.natCast_nonneg j), Int.toNat_natCast],
      by rw [word_of_nonpos _ _ (by omega), neg_neg, Int.toNat_natCast]⟩, normalForm_unique q c⟩

end QOU.UqSl2
