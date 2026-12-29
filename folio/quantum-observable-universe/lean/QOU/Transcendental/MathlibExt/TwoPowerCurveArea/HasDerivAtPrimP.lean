import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.HasDerivAtExpneg
import QOU.Transcendental.MathlibExt.DilogReflection.HasDerivAtLiTwo

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `hasDerivAt_primP`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem hasDerivAt_primP {a : ℝ} (ha : 0 < a) :
    HasDerivAt primP (a * exp (-a) / (1 - exp (-a))) a := by
  have hT : exp (-a) < 1 := by simpa using ha
  have hT0 := exp_pos (-a)
  have hne : 1 - exp (-a) ≠ 0 := by linarith
  have e := hasDerivAt_expneg a
  have d1 := (hasDerivAt_id a).mul ((e.const_sub 1).log hne)
  have d2 := (DilogReflection.hasDerivAt_LiTwo hT0 hT).comp a e
  refine (d1.sub d2).congr_deriv ?_
  simp only [id]
  field_simp
  ring

end TwoPowerCurve
