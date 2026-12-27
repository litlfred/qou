import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegralMFourier
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# `tilt_zero_left`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 tilt_zero_left
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open MeasureTheory UnitAddTorus

variable {ι : Type*} [Fintype ι]

theorem tilt_zero_left (e : ι → ℤ) : tilt 0 e = 1 := by simp [tilt]

end LatticeGreenDecay
