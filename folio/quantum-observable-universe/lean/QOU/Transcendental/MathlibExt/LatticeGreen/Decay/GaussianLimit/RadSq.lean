import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit.RadNonneg

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit`: `rad_sq`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

namespace Frame

theorem rad_sq (x : ι → ℤ) : F.rad x ^ 2 = sq (F.B (castVec x)) := Real.sq_sqrt (sq_nonneg' _)

end Frame

end Walk

end LatticeWalk.Decay
