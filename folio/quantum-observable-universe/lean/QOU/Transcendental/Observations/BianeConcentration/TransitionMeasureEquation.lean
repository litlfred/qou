import QOU.Transcendental.Observations.BianeConcentration.BoundaryExcessIntegral
import Mathlib.MeasureTheory.Measure.Dirac

/-!
# Kerov's weights solve Biane's equation (1.1)

Biane defines the transition measure `m` of a diagram with boundary `ω` by

`(1/z) exp ∫ σ'(x) / (x - z) dx = ∫ m(dx) / (z - x)`, `z` not real, `σ(u) = (ω(u) - |u|) / 2`.

For the boundary of a Young diagram this file proves the equation for the measure with Kerov's weights
`w_k = ∏_j (x_k - y_j) / ∏_{j ≠ k} (x_k - x_j)` at the local minima `x_k` (`transitionMeasure_equation`), and that this
measure is a probability measure.

**Why.** `σ` is a sum of tents, one for each cell (`boundary_eq`), so `σ'` is `1` on the left half and `-1` on the right half
of each tent. A tent over the content `c` contributes the factor `(c - z)² / ((c - 1 - z)(c + 1 - z))` to the exponential
(`exp_integral_tentSlope`). By the second difference over the cells the product of these factors with `1/z` is
`∏ (z - y_j) / ∏ (z - x_k)`, and the weights are the partial fractions of this function.

Archimedean step: T1 transitionMeasure_equation

-- Ref: [biane2001] eq. (1.1) (arXiv math/0006111v2)
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open Finset MeasureTheory

variable (μ : YoungDiagram)

/-- The transition measure of a Young diagram, with Kerov's weights at the local minima. -/
noncomputable def transitionMeasure : Measure ℝ :=
  ∑ x ∈ minima μ, ENNReal.ofReal (transitionWeight μ x) • Measure.dirac (x : ℝ)

instance : IsProbabilityMeasure (transitionMeasure μ) := by
  constructor
  simp only [transitionMeasure, Measure.coe_finset_sum, Finset.sum_apply, Measure.smul_apply, measure_univ, smul_eq_mul, mul_one]
  rw [← ENNReal.ofReal_sum_of_nonneg fun x hx => (transitionWeight_pos μ hx).le, sum_transitionWeight, ENNReal.ofReal_one]

/-- **Biane's equation (1.1)**: the measure with Kerov's weights is the transition measure of the diagram. -/
theorem transitionMeasure_equation {z : ℂ} (hz : z.im ≠ 0) :
    1 / z * Complex.exp (∫ x : ℝ, ((deriv (boundaryExcess μ) x : ℝ) : ℂ) / ((x : ℂ) - z)) =
      ∫ x, 1 / (z - x) ∂transitionMeasure μ := by
  rw [exp_integral_boundaryExcess μ hz, ← sum_transitionWeight_div μ (sub_intCast_ne_zero hz), transitionMeasure,
    integral_finset_sum_measure fun x _ => (integrable_dirac (by simp)).smul_measure ENNReal.ofReal_ne_top]
  refine sum_congr rfl fun x hx => ?_
  rw [integral_smul_measure, integral_dirac, ENNReal.toReal_ofReal (transitionWeight_pos μ hx).le, Complex.real_smul]
  push_cast; ring

end QOU.Observations.BianeConcentration
