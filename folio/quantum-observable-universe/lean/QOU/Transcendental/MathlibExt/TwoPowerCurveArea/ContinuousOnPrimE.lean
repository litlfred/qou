import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.ContinuousOnEta
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.ExpnegMem

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `continuousOn_primE`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem continuousOn_primE : ContinuousOn primE (Ici 0) := by
  unfold primE
  refine ContinuousOn.sub (Continuous.continuousOn ?_)
    (continuousOn_eta.comp (by fun_prop) fun c hc => expneg_mem hc)
  refine (continuous_id.mul (Continuous.log (by fun_prop) fun c => ?_)).neg
  have := exp_pos (-c); positivity

end TwoPowerCurve
