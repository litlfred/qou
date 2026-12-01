import QOU.MassTheory.MTower.HalfRatioState
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Complex.Trigonometric

/-!
# Archimedean `Real.cosh (Real.log q)` Identity for `HalfRatioState` (`ℝ`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/HalfRatioState.lean`.
-/

set_option autoImplicit false

namespace QOU.MTower.HalfRatioState

/-- `[2]/2 = cosh(ln q)`. -/
theorem half_ratio_cosh (q : ℝ) (hq : 0 < q) : (q + q⁻¹) / 2 = Real.cosh (Real.log q) := by
  rw [Real.cosh_eq, Real.exp_neg, Real.exp_log hq]

end QOU.MTower.HalfRatioState
