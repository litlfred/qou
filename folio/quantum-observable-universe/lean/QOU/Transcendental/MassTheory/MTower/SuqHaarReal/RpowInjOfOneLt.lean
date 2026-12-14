import QOU.MassTheory.MTower.SuqHaar
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `SuqHaarReal`, step 1 of 7: `rpow_inj_of_one_lt`

Split from `QOU.Transcendental.MassTheory.MTower.SuqHaarReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SuqHaarReal.lean`.

Archimedean step: T3 rpow_inj_of_one_lt
-/

set_option autoImplicit false

namespace QOU.MTowerF10

/-- The real power `x ↦ q ^ x` is injective for `q > 1`: the instance that the F10c selections in
`QOU.MassTheory.MTower.SuqHaar` take as their injective exponential. -/
theorem rpow_inj_of_one_lt {q x y : ℝ} (hq : 1 < q) (h : q ^ x = q ^ y) : x = y :=
  le_antisymm ((Real.rpow_le_rpow_left_iff hq).mp h.le) ((Real.rpow_le_rpow_left_iff hq).mp h.ge)

end QOU.MTowerF10
