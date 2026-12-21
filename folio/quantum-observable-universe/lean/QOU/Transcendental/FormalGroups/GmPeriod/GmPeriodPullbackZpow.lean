import QOU.Transcendental.FormalGroups.GmPeriod
import Mathlib.MeasureTheory.Integral.CircleIntegral

/-!
# `GmPeriod`, step 2 of 4: `gm_period_pullback_zpow`

Split from `QOU.Transcendental.FormalGroups.GmPeriod` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gm_period_pullback_zpow
-/


namespace QOU.Transcendental.FormalGroups.GmPeriod

open Complex Real


/-- **Pullback along `q ↦ qᵏ` multiplies the period by `k`.** -/
theorem gm_period_pullback_zpow (k : ℤ) :
    (∮ z in C(0, 1), ((k : ℂ) * z ^ (k - 1)) / z ^ k) = 2 * π * I * k := by
  have hcongr : (∮ z in C(0, 1), ((k : ℂ) * z ^ (k - 1)) / z ^ k) =
      ∮ z in C(0, 1), (k : ℂ) * z⁻¹ := by
    apply circleIntegral.integral_congr zero_le_one
    intro z hz
    have hz0 : z ≠ 0 := by
      rintro rfl
      simp at hz
    simp only
    rw [zpow_sub₀ hz0, zpow_one]
    field_simp
  rw [hcongr, circleIntegral.integral_const_mul, gm_period]
  ring


end QOU.Transcendental.FormalGroups.GmPeriod
