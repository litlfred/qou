import QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal.SqSqrt5
import BraidKnotOctonion.KeystoneLRModulusFold
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `KeystoneLRAmplitudeReal`, step 2 of 11: `sqrt5_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sqrt5_pos
-/

namespace QOU.BraidKnot.KeystoneLRAmplitudeReal
open Real

/-- `0 < √5`. -/
lemma sqrt5_pos : (0 : ℝ) < Real.sqrt 5 := Real.sqrt_pos.mpr (by norm_num)
end QOU.BraidKnot.KeystoneLRAmplitudeReal
