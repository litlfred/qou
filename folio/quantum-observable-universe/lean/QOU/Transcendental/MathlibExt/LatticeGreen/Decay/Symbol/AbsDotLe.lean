import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol.QuadLower

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol`: `abs_dot_le`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem abs_dot_le (y : ι → ℤ) (θ : ι → ℝ) : |dot y θ| ≤ (∑ i, |(y i : ℝ)|) * ‖θ‖ := by
  rw [dot, Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (norm_le_pi_norm θ i) (abs_nonneg _)

end Walk

end LatticeWalk.Decay
