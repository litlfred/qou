import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol.SymbLower

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol`: `heat_zero_nonneg`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem heat_zero_nonneg (t : ℝ) : 0 ≤ W.heat t 0 := by
  rw [heat]
  refine mul_nonneg (by positivity) (setIntegral_nonneg measurableSet_zone fun θ _ => ?_)
  simp [dot]; positivity

end Walk

end LatticeWalk.Decay
