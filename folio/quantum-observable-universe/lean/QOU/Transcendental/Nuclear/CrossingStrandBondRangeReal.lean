import Mathlib.Analysis.SpecialFunctions.Exp
import QOU.Nuclear.CrossingStrandBondRange

/-!
# The bond-range hypothesis is consistent: `r ↦ exp(−r/λ)` over `ℝ`

Transcendental companion of `QOU/Nuclear/CrossingStrandBondRange.lean`. For every `λ > 0` the
map `r ↦ Real.exp (−r/λ)` is an instance of `CrossingStrandBondRangeHypothesis ℝ λ`, so the
class is not vacuous. With `λ = λ̄_π` (CAL-3) this is the premise the owner named on
2026-12-04: each crossing strand's bond decays as `e^(−r/λ̄_π)`. The value of `λ̄_π` is a
calibration and does not enter this file.
-/

namespace QOU.Transcendental.Nuclear.CrossingStrandBondRangeReal

open QOU.Nuclear.CrossingStrandBondRange

set_option linter.unnecessarySimpa false in
/-- `r ↦ exp(−r/λ)` satisfies the bond-range hypothesis at range `λ > 0`. -/
noncomputable def expDecay (lam : ℝ) (hlam : 0 < lam) : CrossingStrandBondRangeHypothesis ℝ lam where
  amp r := Real.exp (-r / lam)
  lam_pos := hlam
  amp_zero := by simp
  amp_add r s _ _ := by rw [← Real.exp_add]; congr 1; ring
  amp_pos r _ := Real.exp_pos _
  amp_lam_lt_one := by
    rw [neg_div, div_self hlam.ne']
    have h := Real.exp_lt_exp.mpr (show (-1 : ℝ) < 0 by norm_num)
    simpa using h

end QOU.Transcendental.Nuclear.CrossingStrandBondRangeReal
