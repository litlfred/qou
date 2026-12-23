import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.ExpnegMem

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `tendsto_expneg`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem tendsto_expneg : Tendsto (fun a : ℝ => exp (-a)) atTop (𝓝[Icc 0 1] 0) := by
  refine tendsto_nhdsWithin_iff.mpr ⟨tendsto_exp_neg_atTop_nhds_zero, ?_⟩
  filter_upwards [eventually_ge_atTop 0] with a ha using expneg_mem ha

end TwoPowerCurve
