import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import Mathlib.MeasureTheory.Integral.Pi

/-!
# `norm_tilt`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 norm_tilt
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem norm_tilt (η : ι → ℝ) (v : ι → ℤ) : ‖tilt η v‖ = exp (-(2 * π * dot v η)) := by
  rw [tilt, ← Complex.ofReal_neg, Complex.norm_exp_ofReal]

end LatticeGreenDecay
