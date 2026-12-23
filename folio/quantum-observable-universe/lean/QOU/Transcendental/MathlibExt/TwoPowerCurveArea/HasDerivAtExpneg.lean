import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `hasDerivAt_expneg`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem hasDerivAt_expneg (a : ℝ) : HasDerivAt (fun a : ℝ => exp (-a)) (-exp (-a)) a := by
  simpa using (hasDerivAt_neg a).exp

end TwoPowerCurve
