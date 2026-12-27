import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.Trigonometric

/-!
# `norm_freq_sq`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 norm_freq_sq
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real

variable {ι : Type*} [Fintype ι]

theorem norm_freq_sq (e : ι → ℤ) (k η : ι → ℝ) :
    ‖freq e k η‖ ^ 2 = 4 * π ^ 2 * (dot e k ^ 2 + dot e η ^ 2) := by
  rw [Complex.sq_norm, freq, Complex.normSq_add_mul_I]; ring

end LatticeGreenDecay
