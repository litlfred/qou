import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import Mathlib.MeasureTheory.Integral.Pi

/-!
# `norm_chi`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 norm_chi
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem norm_chi (v : ι → ℤ) (k : ι → ℝ) : ‖chi v k‖ = 1 := Complex.norm_exp_ofReal_mul_I _

end LatticeGreenDecay
