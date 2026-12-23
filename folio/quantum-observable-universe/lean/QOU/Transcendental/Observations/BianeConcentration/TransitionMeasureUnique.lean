import QOU.Transcendental.Observations.BianeConcentration.TransitionMeasureEquation
import QOU.Transcendental.MathlibExt.CauchyTransformUnique.Ext

/-!
# The transition measure is the one solution of Biane's equation (1.1)

Biane defines the transition measure of a diagram as the probability measure `m` with
`(1/z) exp ∫ σ'(x) / (x - z) dx = ∫ m(dx) / (z - x)` for all `z` off the real axis. The measure with Kerov's weights is a solution
(`transitionMeasure_equation`), and a finite measure is determined by its mass and its Cauchy transform
(`ext_of_cauchyTransform`). So for a Young diagram the definition by the equation and Kerov's product formula agree.

Archimedean step: T1 equation_iff_eq_transitionMeasure

-- Ref: [biane2001] eq. (1.1) (arXiv math/0006111v2)
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open MeasureTheory

/-- **Biane's definition agrees with Kerov's formula.** A probability measure `m` on the line satisfies equation (1.1) for the
boundary of the Young diagram `μ` if and only if it has Kerov's weights at the local minima. -/
theorem equation_iff_eq_transitionMeasure (μ : YoungDiagram) (m : Measure ℝ) [IsProbabilityMeasure m] :
    (∀ z : ℂ, z.im ≠ 0 → 1 / z * Complex.exp (∫ x : ℝ, ((deriv (boundaryExcess μ) x : ℝ) : ℂ) / ((x : ℂ) - z)) =
      ∫ x, 1 / (z - x) ∂m) ↔ m = transitionMeasure μ := by
  constructor
  · intro h
    refine QOU.MathlibExt.CauchyTransformUnique.ext_of_cauchyTransform (by rw [measure_univ, measure_univ]) fun z hz => ?_
    rw [← h z hz, transitionMeasure_equation μ hz]
  · rintro rfl z hz
    exact transitionMeasure_equation μ hz

end QOU.Observations.BianeConcentration
