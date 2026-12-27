import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol.ContinuousSq

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol`: `sq_le`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

theorem sq_le (θ : ι → ℝ) : sq θ ≤ Fintype.card ι * ‖θ‖ ^ 2 := by
  rw [sq, ← nsmul_eq_mul, ← Finset.card_univ]
  refine Finset.sum_le_card_nsmul _ _ _ fun i _ => ?_
  rw [← sq_abs]
  exact pow_le_pow_left₀ (abs_nonneg _) (norm_le_pi_norm θ i) 2

end LatticeWalk.Decay
