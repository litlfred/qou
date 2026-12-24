import QOU.Transcendental.Observations.BianeConcentration.BoundaryExcessDeriv
import QOU.Transcendental.Observations.BianeConcentration.TentIntegral

/-!
# The left side of Biane's equation (1.1) is Kerov's rational function

Archimedean step: T1 exp_integral_boundaryExcess

-- Ref: [biane2001] eq. (1.1) (arXiv math/0006111v2)
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open Finset MeasureTheory

variable (μ : YoungDiagram)

/-- `(1/z) exp ∫ σ'(x) / (x - z) dx = ∏ (z - y_j) / ∏ (z - x_k)`. -/
theorem exp_integral_boundaryExcess {z : ℂ} (hz : z.im ≠ 0) :
    1 / z * Complex.exp (∫ x : ℝ, ((deriv (boundaryExcess μ) x : ℝ) : ℂ) / ((x : ℂ) - z)) =
      (∏ y ∈ maxima μ, (z - y)) / ∏ x ∈ minima μ, (z - x) := by
  have h1 : ∫ x : ℝ, ((deriv (boundaryExcess μ) x : ℝ) : ℂ) / ((x : ℂ) - z) =
      ∑ c ∈ μ.cells, ∫ x : ℝ, ((tentSlope (x - content c) : ℝ) : ℂ) / ((x : ℂ) - z) := by
    rw [← integral_finset_sum _ fun c _ => (exp_integral_tentSlope hz (content c)).1]
    refine integral_congr_ae ?_
    filter_upwards [deriv_boundaryExcess_ae μ] with x hx
    rw [hx, Complex.ofReal_sum, sum_div]
  rw [h1, Complex.exp_sum, prod_congr rfl fun c _ => (exp_integral_tentSlope hz (content c)).2,
    one_div_mul_prod_cells μ (sub_intCast_ne_zero hz)]

end QOU.Observations.BianeConcentration
