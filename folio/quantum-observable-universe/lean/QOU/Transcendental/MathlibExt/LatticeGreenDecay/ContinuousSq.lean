import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# `continuous_sq`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 continuous_sq
-/

set_option autoImplicit false

namespace LatticeGreenDecay

variable {ι : Type*} [Fintype ι]

@[fun_prop] theorem continuous_sq : Continuous (sq : (ι → ℝ) → ℝ) := by unfold sq; fun_prop

end LatticeGreenDecay
