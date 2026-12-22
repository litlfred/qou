import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.HasStrictDerivAtLhsLog
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.LhsLogDerivPos

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `strictMonoOn_lhsLog`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem strictMonoOn_lhsLog {n : ℝ} (hn : 1 < n) : StrictMonoOn (lhsLog n) (Ici 0) := by
  refine strictMonoOn_of_deriv_pos (convex_Ici 0)
    (fun b _ => (hasStrictDerivAt_lhsLog n b).hasDerivAt.continuousAt.continuousWithinAt) ?_
  intro b hb
  rw [interior_Ici] at hb
  rw [(hasStrictDerivAt_lhsLog n b).hasDerivAt.deriv]
  exact lhsLog_deriv_pos hn hb.le

end TwoPowerCurve
