import QOU.Transcendental.QCalculus.HabiroTailAction.OneAddInv
import QOU.Transcendental.QCalculus.HabiroTailAction.PhiPos
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The upper limit `ln φ` is where `2 sinh s = 1`

Archimedean step: T1 two_sinh_log_phi
-/

namespace QOU.QBeta.HabiroTailAction

open Real

/-- `2 sinh(ln φ) = φ - φ⁻¹ = 1`. -/
theorem two_sinh_log_phi : 2 * Real.sinh (Real.log phi) = 1 := by
  rw [Real.sinh_eq, Real.exp_neg, Real.exp_log phi_pos]
  linarith [one_add_inv]

end QOU.QBeta.HabiroTailAction
