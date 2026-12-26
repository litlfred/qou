import QOU.Transcendental.Observations.BianeConcentration.TentDerivative
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# The slope of the boundary of a Young diagram

Away from the integers `σ'` is the sum of the slopes of the tents.

Archimedean step: T1 deriv_boundaryExcess_ae

-- Ref: [biane2001] eq. (1.1) (arXiv math/0006111v2)
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open Finset MeasureTheory

variable (μ : YoungDiagram)

theorem deriv_boundaryExcess_ae : ∀ᵐ u : ℝ, deriv (boundaryExcess μ) u = ∑ c ∈ μ.cells, tentSlope (u - content c) := by
  filter_upwards [(Set.countable_range ((↑) : ℤ → ℝ)).ae_notMem volume] with u hu
  have hne : ∀ n m : ℤ, u - n ≠ m := fun n m h => hu ⟨n + m, by push_cast; linarith⟩
  rw [show boundaryExcess μ = fun u : ℝ => ∑ c ∈ μ.cells, tent (u - (content c : ℝ)) from funext (boundaryExcess_eq μ)]
  refine HasDerivAt.deriv (HasDerivAt.fun_sum fun c _ => ?_)
  have h := hasDerivAt_tent (t := u - content c) (by exact_mod_cast hne _ (-1)) (by exact_mod_cast hne _ 0)
    (by exact_mod_cast hne _ 1)
  simpa [Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using h.comp u ((hasDerivAt_id u).sub_const (content c : ℝ))

end QOU.Observations.BianeConcentration
