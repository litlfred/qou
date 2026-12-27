import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull

/-!
# `pointFrame_entries`

Archimedean step: T1 pointFrame_entries
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

noncomputable section

/-- The upper triangular matrix that carries the origin to `p`. -/
def pointFrame (p : Fin 3 → ℝ) : SL2C :=
  slMk (Real.exp (Real.log (p 2) / 2) : ℝ) (((p 0 : ℝ) + (p 1 : ℝ) * Complex.I) * (Real.exp (-(Real.log (p 2) / 2)) : ℝ)) 0
    (Real.exp (-(Real.log (p 2) / 2)) : ℝ) (by
      rw [mul_zero, sub_zero, ← Complex.ofReal_mul, ← Real.exp_add, add_neg_cancel, Real.exp_zero, Complex.ofReal_one])

theorem pointFrame_entries (p : Fin 3 → ℝ) : pointFrame p 0 0 = (Real.exp (Real.log (p 2) / 2) : ℝ) ∧
    pointFrame p 0 1 = ((p 0 : ℝ) + (p 1 : ℝ) * Complex.I) * (Real.exp (-(Real.log (p 2) / 2)) : ℝ) ∧ pointFrame p 1 0 = 0 ∧
    pointFrame p 1 1 = (Real.exp (-(Real.log (p 2) / 2)) : ℝ) := slMk_entries _ _ _ _ _

end

end QOU.HyperbolicVolume.Neumann
