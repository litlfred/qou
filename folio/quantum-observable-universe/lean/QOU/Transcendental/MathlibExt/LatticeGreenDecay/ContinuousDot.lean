import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# `continuous_dot`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 continuous_dot
-/

set_option autoImplicit false

namespace LatticeGreenDecay

variable {ι : Type*} [Fintype ι]

@[fun_prop] theorem continuous_dot (e : ι → ℤ) : Continuous (dot e : (ι → ℝ) → ℝ) := by unfold dot; fun_prop

end LatticeGreenDecay
