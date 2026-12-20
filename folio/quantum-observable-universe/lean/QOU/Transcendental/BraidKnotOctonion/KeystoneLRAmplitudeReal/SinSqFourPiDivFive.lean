import QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal.SinSqThreePiDivFive
import BraidKnotOctonion.KeystoneLRModulusFold
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `KeystoneLRAmplitudeReal`, step 8 of 11: `sin_sq_four_pi_div_five`

Split from `QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sin_sq_four_pi_div_five
-/

namespace QOU.BraidKnot.KeystoneLRAmplitudeReal
open Real

/-- `sin²(4π/5) = (10 − 2√5)/16` — by reflection `sin(4π/5) = sin(π/5)`
(the mark-4 node, `[4] = 1`). -/
theorem sin_sq_four_pi_div_five :
    Real.sin (4 * π / 5) ^ 2 = (10 - 2 * Real.sqrt 5) / 16 := by
  have h : (4 : ℝ) * π / 5 = π - π / 5 := by ring
  rw [h, Real.sin_pi_sub]; exact sin_sq_pi_div_five
end QOU.BraidKnot.KeystoneLRAmplitudeReal
