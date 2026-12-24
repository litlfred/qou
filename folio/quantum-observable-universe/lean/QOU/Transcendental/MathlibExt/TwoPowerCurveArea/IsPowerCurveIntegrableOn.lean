import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.IsPowerCurveIntegralEq

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `IsPowerCurve.integrableOn`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

/-- The integrand is integrable, so the value above is not the default `0`. -/
theorem IsPowerCurve.integrableOn {n : ℝ} (hn : 1 < n) {b : ℝ → ℝ} (h : IsPowerCurve n b) :
    IntegrableOn b (Ioi 0) := by
  by_contra hb
  have := h.integral_eq hn
  rw [integral_undef hb] at this
  have : (0 : ℝ) < π ^ 2 / (4 * n) := by positivity
  linarith

end TwoPowerCurve
