import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.ContinuousOnLiTwo

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `continuousOn_eta`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem continuousOn_eta : ContinuousOn eta (Icc 0 1) := by
  unfold eta
  refine continuousOn_LiTwo.sub ((continuousOn_LiTwo.comp (by fun_prop) ?_).div_const 2)
  intro u hu
  exact ⟨by positivity, by have := hu.1; have := hu.2; show u ^ 2 ≤ 1; nlinarith⟩

end TwoPowerCurve
