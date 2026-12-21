import QOU.Transcendental.FormalGroups.GmPeriod.GmPeriodInversion
import Mathlib.MeasureTheory.Integral.CircleIntegral

/-!
# `GmPeriod`, step 4 of 4: `inv_eight_pi_eq`

Split from `QOU.Transcendental.FormalGroups.GmPeriod` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 inv_eight_pi_eq
-/


namespace QOU.Transcendental.FormalGroups.GmPeriod

open Complex Real


/-- `1/(8π) = (1/4) · |2πi|⁻¹` (arithmetic only). -/
theorem inv_eight_pi_eq : (1 : ℝ) / (8 * Real.pi) = (1 / 4) * ‖2 * (π : ℂ) * I‖⁻¹ := by
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  rw [norm_mul, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Complex.norm_two,
    Real.norm_eq_abs, abs_of_pos hpi]
  field_simp
  ring


end QOU.Transcendental.FormalGroups.GmPeriod
