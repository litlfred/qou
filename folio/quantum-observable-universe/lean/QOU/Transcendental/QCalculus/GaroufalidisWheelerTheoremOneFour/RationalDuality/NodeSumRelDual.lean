/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RationalDuality.DiffCoefDual

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `nodeSum_rel_dual`

The matrix of rational functions is dual to itself under `q ↦ q⁻¹`.

Archimedean step: T3 `nodeSum_rel_dual`
-/

set_option linter.unusedSectionVars false

open Finset Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {a b : Fin (n + 1) → ℂ} {q : ℂ}

/-- the two-variable form of the products of the series and the dual series satisfies the difference equation in the dual series -/
theorem nodeSum_rel_dual (h : GenericParam a b q) (m : ℕ) {y : ℂ} (hy : ArgOff a b q y) :
    ∑ s ∈ Finset.range (n + 1 + 1), diffCoef (fun i => q⁻¹ * a i) (fun i => (q ^ 2)⁻¹ * b i) q⁻¹ s (q⁻¹ ^ m * y) * nodeSum a b q (m + s) ((q ^ (m + s))⁻¹ * y) = 0 := by
  have h0 := h.q0
  set C := ∏ i, q * a i / b i with hC
  have hB : ∏ i, -b i ≠ 0 := Finset.prod_ne_zero_iff.2 fun i _ => neg_ne_zero.2 (h.b0 i)
  simp only [nodeSum, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero fun j _ => ?_
  have hj := h.b0 j
  have h1 := f_rel h.dual j (t := (q ^ (n + 1))⁻¹ * (q⁻¹ ^ m * y) * C) fun k hk => hy.h' (k - (n + 1 + m : ℕ)) (by
    rw [zpow_sub₀ h0, zpow_natCast, zpow_natCast, ← hC, ← hk, pow_add, inv_pow]; field_simp)
  rw [Fintype.card_fin, ← Finset.sum_range_reflect] at h1
  have h2 := congrArg (fun x => nodeWeight b j * (q / b j) ^ m * qhCont (nodeParam a b q j y) * ((b j ^ (n + 1))⁻¹ * ((∏ i, -b i) * x))) h1
  simp only [mul_zero, Finset.mul_sum] at h2
  rw [← h2]
  refine Finset.sum_congr rfl fun s hs => ?_
  have hs : s ≤ n + 1 := by have := Finset.mem_range.1 hs; omega
  have h3 := diffCoef_dual h j hs (q⁻¹ ^ m * y)
  have e1 : qhCont (dualNodeParam a b q j ((q ^ (m + s))⁻¹ * y)) = qhCont (nodeParam (fun i => (q * a i)⁻¹) (fun i => (b i)⁻¹) q j (q ^ (n + 1 - s) * ((q ^ (n + 1))⁻¹ * (q⁻¹ ^ m * y) * C))) := by
    rw [dualNodeParam_eq h]; congr 2
    rw [← hC, show q ^ (n + 1) = q ^ s * q ^ (n + 1 - s) by rw [← pow_add]; congr 1; omega, pow_add, inv_pow]; field_simp
  rw [show n + 1 + 1 - 1 - s = n + 1 - s by omega, e1, show q ^ (m + s) * ((q ^ (m + s))⁻¹ * y) = y from mul_inv_cancel_left₀ (pow_ne_zero _ h0) y,
    show q / (b j)⁻¹ = q * b j by rw [div_inv_eq_mul], ← hC] at *
  generalize qhCont (nodeParam (fun i => (q * a i)⁻¹) _ q j _) = S
  generalize qhCont (nodeParam a b q j y) = S'
  have h4 : ∀ P P' x B : ℂ, B * (P * x) = b j ^ (n + 1) * P' → (b j ^ (n + 1))⁻¹ * (B * (P * (x * S))) = P' * S := fun P P' x B h => by
    have := pow_ne_zero (n + 1) hj
    rw [show B * (P * (x * S)) = B * (P * x) * S by ring, h]; field_simp
  rw [h4 _ _ _ _ h3, pow_add (q / b j)]
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
