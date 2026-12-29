import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol`: `continuous_sq`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

@[fun_prop] theorem continuous_sq : Continuous (sq (R := ℝ) (ι := ι)) := by unfold sq; fun_prop

end LatticeWalk.Decay
