import QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal.Sqrt5Pos
import BraidKnotOctonion.KeystoneLRModulusFold
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `KeystoneLRAmplitudeReal`, step 3 of 11: `sin_sq_pi_div_five`

Split from `QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sin_sq_pi_div_five
-/

namespace QOU.BraidKnot.KeystoneLRAmplitudeReal
open Real

/-- **First flat connection**: `sin²(π/5) = (10 − 2√5)/16`.  Via
`cos(π/5) = (1+√5)/4` (Mathlib) and the Pythagorean identity. -/
theorem sin_sq_pi_div_five :
    Real.sin (π / 5) ^ 2 = (10 - 2 * Real.sqrt 5) / 16 := by
  have hcos : Real.cos (π / 5) = (1 + Real.sqrt 5) / 4 := Real.cos_pi_div_five
  have hpyth : Real.sin (π / 5) ^ 2 + Real.cos (π / 5) ^ 2 = 1 :=
    Real.sin_sq_add_cos_sq (π / 5)
  have hsin : Real.sin (π / 5) ^ 2 = 1 - Real.cos (π / 5) ^ 2 := by linarith
  rw [hsin, hcos]
  linear_combination (-1 / 16 : ℝ) * sq_sqrt5
end QOU.BraidKnot.KeystoneLRAmplitudeReal
