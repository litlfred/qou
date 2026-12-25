import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.OneSubExpnegPos

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `IsPowerCurve.bound_zero`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem IsPowerCurve.bound_zero {n : ℝ} (hn : 1 < n) {b : ℝ → ℝ} (h : IsPowerCurve n b) {a : ℝ}
    (ha : 0 < a) : b a ≤ Real.log (2 * n) / (n - 1) := by
  obtain ⟨hb0, hrel⟩ := h a ha
  have h1 := one_sub_expneg_pos ha
  have p2 := exp_pos (b a)
  have hB : 1 - exp (-(n * a)) ≤ n * (1 - exp (-a)) := by
    have := one_add_mul_self_le_rpow_one_add (s := exp (-a) - 1)
      (by have := exp_pos (-a); linarith) hn.le
    rw [show 1 + (exp (-a) - 1) = exp (-a) by ring, ← Real.exp_mul,
      show -a * n = -(n * a) by ring] at this
    linarith
  have h3 : 1 + exp (n * b a) ≤ n * (1 + exp (b a)) := by
    refine le_of_mul_le_mul_right ?_ h1
    rw [hrel]
    nlinarith
  have h4 : 1 ≤ exp (b a) := Real.one_le_exp hb0.le
  have h5 : exp (n * b a) ≤ 2 * n * exp (b a) := by nlinarith
  have h6 := Real.log_le_log (exp_pos _) h5
  rw [Real.log_exp, Real.log_mul (by linarith) p2.ne', Real.log_exp] at h6
  rw [le_div_iff₀ (by linarith)]
  linarith

end TwoPowerCurve
