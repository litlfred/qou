import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.MassTheory.SaddleQShiftOffset
import QOU.Core.QStep
import QOU.Core.MassVolDensity

/-!
# `MassVolDensity`, step 1 of 13: `h_crossing_eq_two_sinh_log`

Split from `QOU.Transcendental.MassTheory.MassVolDensity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassVolDensity.lean`.

Archimedean step: T3 h_crossing_eq_two_sinh_log
-/

namespace QOU.Mass

/-- The doublet quantum integer `[2]_q = q + q⁻¹` (local copy of
    `HadronicMass.bracket_2_q`). -/
noncomputable def bracket_2_q (q : ℝ) : ℝ := q + q⁻¹

/-- **`h = 2·sinh(log q)`** — the Hecke crossing scale is the *odd*
    hyperbolic function of the rapidity `η = log q`. -/
theorem h_crossing_eq_two_sinh_log (q : ℝ) (hq : 0 < q) :
    h_crossing q = 2 * Real.sinh (Real.log q) := by
  unfold h_crossing
  rw [Real.sinh_eq, Real.exp_log hq, Real.exp_neg, Real.exp_log hq]
  ring

end QOU.Mass
