import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `expneg_mem`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem expneg_mem {c : ℝ} (hc : 0 ≤ c) : exp (-c) ∈ Icc (0 : ℝ) 1 :=
  ⟨(exp_pos _).le, by simpa using hc⟩

end TwoPowerCurve
