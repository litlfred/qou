import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit.ContinuousPair

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit`: `abs_pair_le`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

theorem abs_pair_le (x θ : ι → ℝ) : |pair x θ| ≤ √(sq x) * √(sq θ) := by
  rw [← sqrt_mul (sq_nonneg' x), ← sqrt_sq_eq_abs]
  exact sqrt_le_sqrt (Finset.sum_mul_sq_le_sq_mul_sq _ _ _)

end LatticeWalk.Decay
