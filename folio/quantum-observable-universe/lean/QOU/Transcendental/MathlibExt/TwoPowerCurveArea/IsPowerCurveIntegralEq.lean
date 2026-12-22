import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.PrimEZero
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.PrimPZero
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.IsPowerCurveHasDerivAtPot
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.IsPowerCurveTendstoPotZero
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.IsPowerCurveTendstoPotAtTop
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `IsPowerCurve.integral_eq`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

/-- **The area under the curve is `π²/(4n)`**, for every real `n > 1`. -/
theorem IsPowerCurve.integral_eq {n : ℝ} (hn : 1 < n) {b : ℝ → ℝ} (h : IsPowerCurve n b) :
    ∫ a in Ioi (0 : ℝ), b a = π ^ 2 / (4 * n) := by
  have hn0 : 0 < n := zero_lt_one.trans hn
  set g : ℝ → ℝ := fun s => n * pot s (b s) - pot (n * s) (n * b s) with hg
  have hg0 : g 0 = (n - 1) * primP 0 := by simp only [hg, pot]; ring_nf
  have hz : Tendsto g (𝓝[>] 0) (𝓝 (g 0)) := by
    have t1 := h.tendsto_pot_zero hn one_pos
    simp only [one_mul] at t1
    have := (t1.const_mul n).sub (h.tendsto_pot_zero hn hn0)
    rwa [show n * primP 0 - primP 0 = g 0 by rw [hg0]; ring] at this
  have hcont : ContinuousWithinAt g (Ici 0) 0 := continuousWithinAt_Ioi_iff_Ici.mp hz
  have htop : Tendsto g atTop (𝓝 ((n - 1) * -primE 0)) := by
    have t1 := h.tendsto_pot_atTop hn one_pos
    simp only [one_mul] at t1
    have := (t1.const_mul n).sub (h.tendsto_pot_atTop hn hn0)
    rwa [show n * -primE 0 - -primE 0 = (n - 1) * -primE 0 by ring] at this
  have key := integral_Ioi_of_hasDerivAt_of_nonneg hcont
    (fun a ha => h.hasDerivAt_pot hn ha)
    (fun a ha => mul_nonneg (by nlinarith) (h a ha).1.le) htop
  rw [MeasureTheory.integral_const_mul, hg0, primP_zero, primE_zero] at key
  have hne : n ^ 2 - n ≠ 0 := by nlinarith
  rw [eq_div_iff (by positivity)]
  refine mul_left_cancel₀ (show n - 1 ≠ 0 by linarith) ?_
  linear_combination 4 * key

end TwoPowerCurve
