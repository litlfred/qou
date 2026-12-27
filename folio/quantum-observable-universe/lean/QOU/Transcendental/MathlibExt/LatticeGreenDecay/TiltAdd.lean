import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegralMFourier
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# `tilt_add`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 tilt_add
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open MeasureTheory UnitAddTorus

variable {ι : Type*} [Fintype ι]

theorem tilt_add (η : ι → ℝ) (e f : ι → ℤ) : tilt η (e + f) = tilt η e * tilt η f := by
  rw [tilt, tilt, tilt, ← Complex.exp_add, dot_add]; congr 1; push_cast; ring

end LatticeGreenDecay
