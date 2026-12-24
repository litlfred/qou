import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.HasDerivAtEta
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.HasDerivAtExpneg

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `hasDerivAt_primE`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem hasDerivAt_primE {c : ℝ} (hc : 0 < c) :
    HasDerivAt primE (c * exp (-c) / (1 + exp (-c))) c := by
  have hT : exp (-c) < 1 := by simpa using hc
  have hT0 := exp_pos (-c)
  have hne : 1 + exp (-c) ≠ 0 := by linarith
  have e := hasDerivAt_expneg c
  have d1 := ((hasDerivAt_id c).mul ((e.const_add 1).log hne)).neg
  have d2 := (hasDerivAt_eta hT0 hT).comp c e
  refine (d1.sub d2).congr_deriv ?_
  simp only [id]
  field_simp
  ring

end TwoPowerCurve
