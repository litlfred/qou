import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.LiTwoOne

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `primE_zero`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem primE_zero : primE 0 = -(π ^ 2 / 12) := by
  simp only [primE, eta, neg_zero, exp_zero, one_pow, LiTwo_one]
  ring

end TwoPowerCurve
