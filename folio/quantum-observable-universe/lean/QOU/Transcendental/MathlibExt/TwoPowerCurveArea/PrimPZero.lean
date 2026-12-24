import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.LiTwoOne

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `primP_zero`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem primP_zero : primP 0 = -(π ^ 2 / 6) := by
  simp [primP, LiTwo_one]

end TwoPowerCurve
