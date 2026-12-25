import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `tendsto_mul_expneg`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem tendsto_mul_expneg : Tendsto (fun a : ℝ => a * exp (-a)) atTop (𝓝 0) := by
  simpa using tendsto_pow_mul_exp_neg_atTop_nhds_zero 1

end TwoPowerCurve
