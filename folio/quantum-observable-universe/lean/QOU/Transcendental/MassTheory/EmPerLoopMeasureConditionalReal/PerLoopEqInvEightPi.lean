import Mathlib.Analysis.Real.Pi.Bounds
import QOU.MassTheory.EmPerLoopMeasureConditional
import QOU.MassTheory.EmFormBLoopMeasure

/-!
# `EmPerLoopMeasureConditionalReal`, step 1 of 2: `perLoop_eq_inv_eight_pi`

Split from `QOU.Transcendental.MassTheory.EmPerLoopMeasureConditionalReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EmPerLoopMeasureConditionalReal.lean`.

Archimedean step: T1 perLoop_eq_inv_eight_pi
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace EmPerLoopMeasureConditionalReal

open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.MassTheory.EmFormBLoopMeasure

/-- **Hypothesis (Clause A).** The heat-kernel leading coefficient is `1/(4π)`. -/
class HeatKernelLeadingCoeff (a₀ : ℝ) : Prop where
  eq : a₀ = 1 / (4 * Real.pi)

/-- Conditional on Φ (`GermPeriodShare`) and Clause A, `μ₁ = 1/(8π)`. -/
theorem perLoop_eq_inv_eight_pi (μ₁ a₀ : ℝ) [GermPeriodShare μ₁ a₀]
    [ha : HeatKernelLeadingCoeff a₀] : μ₁ = 1 / (8 * Real.pi) := by
  rw [perLoop_eq_half_heatKernel μ₁ a₀ (isUnit_iff_ne_zero.mpr two_ne_zero),
    Ring.inverse_eq_inv', ha.eq]
  have : Real.pi ≠ 0 := Real.pi_ne_zero
  field_simp; ring

end EmPerLoopMeasureConditionalReal
end QOU.Archimedean
