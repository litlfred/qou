import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.MathlibExt.PoincareLemma

/-!
# The mean of the cone operators is bounded for the integral norm, step 1 of 3: `lintegral_comp_affine_le`

The overview is in `QOU.Transcendental.MathlibExt.ConeIntegralBound`.

Archimedean step: T3 `Poincare.lintegral_comp_affine_le`
-/

namespace MathlibExt.Poincare

open MeasureTheory Set
open scoped Topology ENNReal

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {μ : Measure E} [μ.IsAddHaarMeasure]

/-- An affine change of variables with a factor at least `1/2`. -/
theorem lintegral_comp_affine_le {g : E → ℝ≥0∞} (hg : Measurable g) (c : E) {r : ℝ}
    (hr : 1 / 2 ≤ r) :
    ∫⁻ x, g (c + r • x) ∂μ ≤ 2 ^ Module.finrank ℝ E * ∫⁻ y, g y ∂μ := by
  have hr0 : 0 < r := by linarith
  have h₁ : ∫⁻ x, g (c + r • x) ∂μ = ∫⁻ y, g (c + y) ∂(Measure.map (r • ·) μ) :=
    (lintegral_map (hg.comp (measurable_const_add c)) (measurable_const_smul r)).symm
  rw [h₁, Measure.map_addHaar_smul μ hr0.ne', lintegral_smul_measure,
    lintegral_add_left_eq_self g c, smul_eq_mul]
  refine mul_le_mul_right' ?_ _
  rw [abs_of_nonneg (by positivity), ← inv_pow, ENNReal.ofReal_pow (by positivity)]
  refine pow_le_pow_left₀ (zero_le _) ?_ _
  rw [show (2 : ℝ≥0∞) = ENNReal.ofReal 2 by simp]
  refine ENNReal.ofReal_le_ofReal ?_
  rw [inv_le_comm₀ hr0 two_pos]
  linarith

end MathlibExt.Poincare
