import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.OneSubExpnegPos

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `IsPowerCurve.lhsLog_eq`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem IsPowerCurve.lhsLog_eq {n : ℝ} (hn : 1 < n) {b : ℝ → ℝ} (h : IsPowerCurve n b) {a : ℝ}
    (ha : 0 < a) :
    lhsLog n (b a) = Real.log (1 - exp (-(n * a))) - Real.log (1 - exp (-a)) := by
  have h1 := one_sub_expneg_pos ha
  have h2 := one_sub_expneg_pos (mul_pos (zero_lt_one.trans hn) ha)
  have p1 := exp_pos (n * b a)
  have p2 := exp_pos (b a)
  have := congrArg Real.log (h a ha).2
  rw [Real.log_mul (by linarith) h1.ne', Real.log_mul h2.ne' (by linarith)] at this
  unfold lhsLog
  linarith

end TwoPowerCurve
