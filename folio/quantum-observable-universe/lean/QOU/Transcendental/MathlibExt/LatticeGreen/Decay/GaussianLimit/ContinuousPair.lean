import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit`: `continuous_pair`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

@[fun_prop] theorem continuous_pair (x : ι → ℝ) : Continuous (pair x) := by unfold pair; fun_prop

end LatticeWalk.Decay
