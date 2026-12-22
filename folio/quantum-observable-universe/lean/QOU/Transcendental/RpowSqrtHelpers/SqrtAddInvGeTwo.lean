import QOU.Transcendental.RpowSqrtHelpers.RealSqrtLtOfLtSq
import MathlibExt.Core
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `RpowSqrtHelpers`, step 5 of 6: `sqrt_add_inv_ge_two`

Split from `QOU.Transcendental.RpowSqrtHelpers` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sqrt_add_inv_ge_two
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

/-- **AM-GM for `√x + 1/√x`**: for `x > 0`, `√x + 1/√x ≥ 2`.

    Direct corollary of `add_inv_ge_two` applied to `t := √x`. -/
theorem sqrt_add_inv_ge_two (x : ℝ) (hx : 0 < x) :
    Real.sqrt x + 1 / Real.sqrt x ≥ 2 := by
  exact add_inv_ge_two (Real.sqrt x) (Real.sqrt_pos.mpr hx)

end QOU.MathlibExt
