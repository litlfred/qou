/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerPeriodSwap.FaddeevPhiTau

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `resPh_swap`

The state integral for `Im τ < 0`, by exchange of the periods.

Archimedean step: T3 `resPh_swap`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

theorem resPh_swap {τ : ℂ} (h : τ.im ≠ 0) : resPh τ = τ * resPh τ⁻¹ := by
  have hs : τ ∈ slitPlane := Or.inr h
  have h0 := slitPlane_ne_zero hs
  unfold resPh
  have h1 := faddeevPhi_symm (y := τ) hs (fun ⟨m, n, hk⟩ => by
    have h1 := congrArg im hk
    simp at h1
    have h2 : (n : ℝ) = -1 := mul_right_cancel₀ h (by linarith)
    have : (0 : ℝ) ≤ n := n.cast_nonneg
    linarith)
  rw [div_self h0] at h1
  rw [h1, faddeevPhi_tau h, show (1 + τ⁻¹) / 2 = (1 + τ) / 2 / τ by field_simp; ring, faddeevPhi_symm hs (half_cone h),
    show ((1 + τ) / 2 / τ) ^ 2 / (2 * τ⁻¹) = ((1 + τ) / 2) ^ 2 / (2 * τ) by field_simp]
  field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
