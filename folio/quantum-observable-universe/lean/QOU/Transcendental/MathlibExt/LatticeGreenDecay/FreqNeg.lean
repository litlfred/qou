import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.Trigonometric

/-!
# `freq_neg`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 freq_neg
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real

variable {ι : Type*} [Fintype ι]

theorem freq_neg (e : ι → ℤ) (k η : ι → ℝ) : freq (-e) k η = -freq e k η := by
  simp only [freq, dot_neg]; push_cast; ring

end LatticeGreenDecay
