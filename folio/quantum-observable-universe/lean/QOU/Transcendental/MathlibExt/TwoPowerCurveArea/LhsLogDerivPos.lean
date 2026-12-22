import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `lhsLog_deriv_pos`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem lhsLog_deriv_pos {n b : ℝ} (hn : 1 < n) (hb : 0 ≤ b) :
    0 < n / (1 + exp (-(n * b))) - 1 / (1 + exp (-b)) := by
  have h : exp (-(n * b)) ≤ exp (-b) := by
    rw [exp_le_exp]; nlinarith
  have p1 := exp_pos (-(n * b))
  have p2 := exp_pos (-b)
  rw [sub_pos, div_lt_div_iff₀ (by linarith) (by linarith)]
  nlinarith

end TwoPowerCurve
