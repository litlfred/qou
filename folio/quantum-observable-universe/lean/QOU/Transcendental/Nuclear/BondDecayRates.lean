import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import QOU.Core.BondDecayRates

/-!
# BondDecayRates: the archimedean step

The algebraic part of this module lives in `QOU.Core.BondDecayRates` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `tanh_log_eq` (kept with it, because their statements or proofs are analytic or use it: `like_nucleon_rates_coincide`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 tanh_log_eq
-/
namespace QOU.QBeta

/-- `tanh(ln q) = (q² − 1)/(q² + 1)` for `q > 0`. This is the coefficient that
turns the colour weight `δ` into the p–n bond's departure from `−1`, and at the
substrate pin it is `0.103963710` — the odd-to-even ratio
`interaction-sector-taxonomy.md` derives for the electromagnetic coupling. -/
theorem tanh_log_eq {q : ℝ} (hq : 0 < q) :
    Real.tanh (Real.log q) = (q ^ 2 - 1) / (q ^ 2 + 1) := by
  rw [Real.tanh_eq_sinh_div_cosh, Real.sinh_eq, Real.cosh_eq, Real.exp_log hq,
      Real.exp_neg, Real.exp_log hq]
  have h2 : q ^ 2 + 1 > 0 := by positivity
  field_simp
  try ring

end QOU.QBeta
