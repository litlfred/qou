/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RationalDuality.DualNodeParamEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `diffCoef_dual`

The matrix of rational functions is dual to itself under `q ↦ q⁻¹`.

Archimedean step: T3 `diffCoef_dual`
-/

set_option linter.unusedSectionVars false

open Finset Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {a b : Fin (n + 1) → ℂ} {q : ℂ}

/-- the coefficients of the difference equation of the dual series -/
theorem diffCoef_dual (h : GenericParam a b q) (j : Fin (n + 1)) {s : ℕ} (hs : s ≤ n + 1) (u : ℂ) :
    (∏ i, -b i) * (diffCoef (fun i => (q * a i)⁻¹) (fun i => (b i)⁻¹) q (n + 1 - s) ((q ^ (n + 1))⁻¹ * u * ∏ i, q * a i / b i) * (q * b j) ^ (n + 1 - s)) =
      b j ^ (n + 1) * (diffCoef (fun i => q⁻¹ * a i) (fun i => (q ^ 2)⁻¹ * b i) q⁻¹ s u * (q / b j) ^ s) := by
  have h0 := h.q0
  have hj := h.b0 j
  have r1 := prodPoly_inv (fun i => Units.mk0 (b i) (h.b0 i)) (s := s) (by rwa [Fintype.card_fin])
  have r2 := prodPoly_inv (fun i => Units.mk0 (a i) (h.a0 i)) (s := s) (by rwa [Fintype.card_fin])
  simp only [Units.val_mk0, Units.val_inv_eq_inv_val, Fintype.card_fin] at r1 r2
  have e1 : ∏ i, q * a i / b i = q ^ (n + 1) * (∏ i, -a i) / ∏ i, -b i := by
    rw [Finset.prod_div_distrib, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin, Finset.prod_neg, Finset.prod_neg,
      mul_div_assoc, mul_div_assoc, mul_div_mul_left _ _ (by simp)]
  have hB : ∏ i, -b i ≠ 0 := Finset.prod_ne_zero_iff.2 fun i _ => neg_ne_zero.2 (h.b0 i)
  have e2 : (prodPoly fun i => (q * a i)⁻¹).coeff (n + 1 - s) = q⁻¹ ^ (n + 1 - s) * (prodPoly fun i => (a i)⁻¹).coeff (n + 1 - s) := by
    rw [← prodPoly_smul]; congr 2; refine congrArg _ (funext fun i => ?_); rw [mul_inv]
  obtain ⟨k, hk⟩ : ∃ k, n + 1 = s + k := ⟨_, (Nat.add_sub_cancel' hs).symm⟩
  have hk' : n + 1 - s = k := by omega
  unfold diffCoef
  rw [e2, prodPoly_smul, prodPoly_smul, ← r1, ← r2, e1, hk', show q ^ (n + 1) = q ^ s * q ^ k by rw [← pow_add, ← hk], show b j ^ (n + 1) = b j ^ s * b j ^ k by rw [← pow_add, ← hk]]
  generalize ∏ i, -b i = B at hB ⊢
  generalize ∏ i, -a i = A
  generalize (prodPoly fun i => (b i)⁻¹).coeff k = X
  generalize (prodPoly fun i => (a i)⁻¹).coeff k = Y
  simp only [inv_pow, div_pow, mul_pow, inv_inv, ← pow_mul]
  field_simp
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
