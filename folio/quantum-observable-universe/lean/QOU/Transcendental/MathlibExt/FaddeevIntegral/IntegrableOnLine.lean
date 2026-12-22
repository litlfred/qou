/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineNeZero

/-!
# Faddeev's integral on the axis

Archimedean step: T3 `integrable_on_line`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- A continuous function bounded by a multiple of `|t + ic|⁻²` is integrable. -/
theorem integrable_on_line {c : ℝ} (hc : 0 < c) {f : ℝ → ℂ} {K : ℝ} (hf : Continuous f)
    (hb : ∀ t, ‖f t‖ ≤ K * ‖((t : ℂ) + c * I)⁻¹‖ ^ 2) : Integrable f := by
  have hK : 0 ≤ K := by
    have h := (norm_nonneg _).trans (hb 0)
    have h1 : 0 < ‖(((0:ℝ) : ℂ) + c * I)⁻¹‖ ^ 2 := by
      exact pow_pos (norm_pos_iff.2 (inv_ne_zero (line_ne_zero hc 0))) 2
    exact nonneg_of_mul_nonneg_left h h1
  refine (integrable_inv_one_add_sq.const_mul (K * (1 + (c ^ 2)⁻¹))).mono' hf.aestronglyMeasurable
    (Eventually.of_forall fun t => (hb t).trans ?_)
  have h1 : ‖((t : ℂ) + c * I)⁻¹‖ ^ 2 = (t ^ 2 + c ^ 2)⁻¹ := by
    rw [norm_inv, inv_pow, ← normSq_eq_norm_sq]; congr 1; simp [normSq_apply]; ring
  rw [h1, mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ hK
  have hc2 : 0 < c ^ 2 := by positivity
  rw [← div_eq_mul_inv, le_div_iff₀ (by positivity), inv_mul_le_iff₀ (by positivity)]
  have : (t ^ 2 + c ^ 2) * (1 + (c ^ 2)⁻¹) = t ^ 2 + c ^ 2 + t ^ 2 * (c ^ 2)⁻¹ + 1 := by
    field_simp
    ring
  rw [this]; have : 0 ≤ t ^ 2 * (c ^ 2)⁻¹ := by positivity
  linarith

end Complex.Faddeev
