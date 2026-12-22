import BraidKnotOctonion.KeystoneLRModulusFold
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `KeystoneLRAmplitudeReal`, step 1 of 11: `sq_sqrt5`

Split from `QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sq_sqrt5
-/

namespace QOU.BraidKnot.KeystoneLRAmplitudeReal

open Real

/-- `√5 ^ 2 = 5`. -/
lemma sq_sqrt5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
end QOU.BraidKnot.KeystoneLRAmplitudeReal
