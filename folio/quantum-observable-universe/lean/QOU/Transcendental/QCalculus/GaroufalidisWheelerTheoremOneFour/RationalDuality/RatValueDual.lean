/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RationalDuality.NodeSumRelDual

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ratValue_dual`

The matrix of rational functions is dual to itself under `q ↦ q⁻¹`.

Archimedean step: T3 `ratValue_dual`
-/

set_option linter.unusedSectionVars false

open Finset Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {a b : Fin (n + 1) → ℂ} {q : ℂ}

/-- **Duality of the rational functions.** -/
theorem ratValue_dual (h : GenericParam a b q) {y : ℂ} (hy : ArgOff a b q y) (m : ℕ) :
    nodeSum a b q m ((q ^ m)⁻¹ * y) = ratValue (n + 1) (diffCoef (fun i => q⁻¹ * a i) (fun i => (q ^ 2)⁻¹ * b i) q⁻¹) q⁻¹ y m := by
  have h0 := h.q0
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    obtain ⟨h1, h2⟩ := hy.nat h0 m
    rw [ratValue]
    split_ifs with h3 h4
    · rw [dual h (by rwa [Fintype.card_fin]) h1 h2, if_pos h4, h4, pow_zero, inv_one, one_mul]
    · rw [dual h (by rwa [Fintype.card_fin]) h1 h2, if_neg h4]
    · have h5 := nodeSum_rel_dual h (m - (n + 1)) hy
      rw [Finset.sum_range_succ, show m - (n + 1) + (n + 1) = m by omega, ← Fin.sum_univ_eq_sum_range
        (fun s => diffCoef (fun i => q⁻¹ * a i) (fun i => (q ^ 2)⁻¹ * b i) q⁻¹ s (q⁻¹ ^ (m - (n + 1)) * y) * nodeSum a b q (m - (n + 1) + s) ((q ^ (m - (n + 1) + s))⁻¹ * y))] at h5
      have h6 : diffCoef (fun i => q⁻¹ * a i) (fun i => (q ^ 2)⁻¹ * b i) q⁻¹ (n + 1) (q⁻¹ ^ (m - (n + 1)) * y) ≠ 0 := by
        have h7 := diffCoef_top (a := fun i => q⁻¹ * a i) (b := fun i => (q ^ 2)⁻¹ * b i) (inv_ne_zero h0) (fun i => mul_ne_zero (inv_ne_zero (pow_ne_zero 2 h0)) (h.b0 i)) (q⁻¹ ^ (m - (n + 1)) * y)
        rw [Fintype.card_fin] at h7
        rw [h7]
        refine mul_ne_zero (Finset.prod_ne_zero_iff.2 fun i _ => neg_ne_zero.2 (div_ne_zero (mul_ne_zero (inv_ne_zero (pow_ne_zero 2 h0)) (h.b0 i)) (inv_ne_zero h0)))
          (sub_ne_zero.2 fun h8 => hy.h' (-(m : ℤ)) ?_)
        have h9 : ∏ i, q⁻¹ * (q⁻¹ * a i) / ((q ^ 2)⁻¹ * b i) = q⁻¹ ^ (n + 1) * ∏ i, q * a i / b i := by
          rw [show q⁻¹ ^ (n + 1) = ∏ _i : Fin (n + 1), q⁻¹ by simp, ← Finset.prod_mul_distrib]
          refine Finset.prod_congr rfl fun i _ => ?_
          have := h.b0 i
          field_simp
        rw [h9] at h8
        rw [zpow_neg, zpow_natCast, h8, ← inv_pow, show q⁻¹ ^ m = q⁻¹ ^ (m - (n + 1)) * q⁻¹ ^ (n + 1) by rw [← pow_add]; congr 1; omega]
        ring
      rw [eq_div_iff h6, eq_neg_iff_add_eq_zero, ← h5, add_comm]
      congr 1
      swap; · ring
      exact Finset.sum_congr rfl fun s _ => by rw [ih _ (by have := s.2; omega)]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
