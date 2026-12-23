import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `IsPowerCurve.bound_atTop`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem IsPowerCurve.bound_atTop {n : ℝ} (hn : 1 < n) {b : ℝ → ℝ} (h : IsPowerCurve n b) {a : ℝ}
    (ha : 1 ≤ a) : b a ≤ 4 / (n - 1) * exp (-a) := by
  obtain ⟨hb0, hrel⟩ := h a (by linarith)
  have hT0 := exp_pos (-a)
  have hT0' := exp_pos (-(n * a))
  have hT : exp (-a) ≤ 1 / 2 := by
    rw [exp_neg, inv_le_comm₀ (exp_pos _) (by norm_num)]
    have := Real.add_one_le_exp a
    norm_num; linarith
  have h4 : 1 ≤ exp (b a) := Real.one_le_exp hb0.le
  have e : exp (n * b a) = exp (b a) * exp ((n - 1) * b a) := by rw [← exp_add]; ring_nf
  have h5 := Real.add_one_le_exp ((n - 1) * b a)
  have h6 : exp (b a) * ((n - 1) * b a) ≤ exp (n * b a) - exp (b a) := by rw [e]; nlinarith
  have h7 : (exp (n * b a) - exp (b a)) * (1 - exp (-a)) ≤ exp (-a) * (2 * exp (b a)) := by
    nlinarith [mul_pos hT0' (show 0 < 1 + exp (b a) by linarith)]
  have h8 : (n - 1) * b a * (1 - exp (-a)) ≤ 2 * exp (-a) := by
    refine le_of_mul_le_mul_left ?_ (exp_pos (b a))
    nlinarith
  have h9 : 0 < (n - 1) * b a := mul_pos (by linarith) hb0
  rw [div_mul_eq_mul_div, le_div_iff₀ (by linarith)]
  nlinarith

end TwoPowerCurve
