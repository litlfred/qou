import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `one_sub_expneg_pos`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem one_sub_expneg_pos {a : ℝ} (ha : 0 < a) : 0 < 1 - exp (-a) := by
  have : exp (-a) < 1 := by simpa using ha
  linarith

end TwoPowerCurve
