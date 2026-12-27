import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit.IntegralCompLinearEquiv

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit`: `rad_nonneg`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

variable {W} (F : W.Frame)

namespace Frame

/-- The length of a lattice vector in the inverse of the quadratic form. -/
noncomputable def rad (x : ι → ℤ) : ℝ := √(sq (F.B (castVec x)))

theorem rad_nonneg (x : ι → ℤ) : 0 ≤ F.rad x := sqrt_nonneg _

end Frame

end Walk

end LatticeWalk.Decay
