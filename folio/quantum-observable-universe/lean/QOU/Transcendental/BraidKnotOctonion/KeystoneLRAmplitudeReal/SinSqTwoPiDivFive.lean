import QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal.SinSqPiDivFive
import BraidKnotOctonion.KeystoneLRModulusFold
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `KeystoneLRAmplitudeReal`, step 4 of 11: `sin_sq_two_pi_div_five`

Split from `QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sin_sq_two_pi_div_five
-/

namespace QOU.BraidKnot.KeystoneLRAmplitudeReal
open Real

/-- **Second flat connection** (Galois conjugate): `sin²(2π/5) = (10 + 2√5)/16`.
Via the sine double angle `sin(2π/5) = 2·sin(π/5)·cos(π/5)` and
`cos(π/5) = (1+√5)/4`. -/
theorem sin_sq_two_pi_div_five :
    Real.sin (2 * π / 5) ^ 2 = (10 + 2 * Real.sqrt 5) / 16 := by
  have hangle : (2 : ℝ) * π / 5 = 2 * (π / 5) := by ring
  have hcos : Real.cos (π / 5) = (1 + Real.sqrt 5) / 4 := Real.cos_pi_div_five
  have hdbl : Real.sin (2 * (π / 5)) = 2 * Real.sin (π / 5) * Real.cos (π / 5) :=
    Real.sin_two_mul (π / 5)
  have hexpand : Real.sin (2 * (π / 5)) ^ 2
      = 4 * Real.sin (π / 5) ^ 2 * Real.cos (π / 5) ^ 2 := by rw [hdbl]; ring
  rw [hangle, hexpand, sin_sq_pi_div_five, hcos]
  linear_combination (-(Real.sqrt 5 - 3) / 32) * sq_sqrt5
end QOU.BraidKnot.KeystoneLRAmplitudeReal
