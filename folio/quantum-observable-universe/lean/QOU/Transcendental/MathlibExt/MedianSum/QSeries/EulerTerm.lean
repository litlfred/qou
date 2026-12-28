import QOU.Transcendental.MathlibExt.MedianSum.QSeries.MedConstStep

/-!
# The mean of the two ray integrals of a `q`-series: `euler_term`

A step of `QSeries`.

Archimedean step: T2 euler_term
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- Euler's integral for one term of the `q`-series. -/
theorem euler_term {p : ℝ} (hp : 0 < p) {w : ℂ} (hw : 0 < w.im) {n : ℕ} (hn : 0 < n) :
    2 * (exp ((p + 1) * log w) * ∫ s in Ioi (0 : ℝ), exp (2 * Real.pi * I * n * ((1 + s) * w)) *
      (s : ℂ) ^ (p : ℂ)) =
    medConst p * ((n : ℂ) ^ (-((p + 1 : ℝ) : ℂ)) * exp (2 * Real.pi * I * n * w)) := by
  have hw0 : w ≠ 0 := fun h0 => by simp [h0] at hw
  have hn' : (0 : ℝ) < 2 * Real.pi * n := by positivity
  have hn0 : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
  set r : ℂ := (2 * Real.pi * n : ℝ) * (-I * w) with hr
  have hre : 0 < r.re := by
    rw [hr, re_ofReal_mul]
    simp only [neg_mul, neg_re, I_mul_re, neg_neg]
    positivity
  have h1 := integral_cpow_mul_exp_neg_mul_of_re_pos (a := (p : ℂ) + 1) (r := r)
    (by simp; linarith) hre
  have h2 : ∫ s in Ioi (0 : ℝ), exp (2 * Real.pi * I * n * ((1 + s) * w)) * (s : ℂ) ^ (p : ℂ) =
      exp (2 * Real.pi * I * n * w) * (r ^ (-((p : ℂ) + 1)) * Gamma (p + 1)) := by
    rw [← h1, ← integral_const_mul]
    refine integral_congr_ae (.of_forall fun s => ?_)
    have h0 : exp (2 * Real.pi * I * n * ((1 + s) * w)) =
        exp (2 * Real.pi * I * n * w) * exp (-(r * s)) := by
      rw [← exp_add, hr]; congr 1; push_cast; ring
    simp only [add_sub_cancel_right]
    rw [h0]; ring
  have ha0 : 0 ≤ w.arg := arg_nonneg_iff.2 hw.le
  have ha1 : w.arg ≤ Real.pi := arg_le_pi w
  have h3 : log (-I * w) = log w - Real.pi / 2 * I := by
    rw [log_mul_eq_add_log_iff (neg_ne_zero.2 I_ne_zero) hw0 |>.2, log_neg_I]
    · ring
    · rw [arg_neg_I]; constructor <;> linarith [Real.pi_pos]
  have h4 : r ^ (-((p : ℂ) + 1)) =
      exp (-((p : ℂ) + 1) * (Real.log (2 * Real.pi) + log n + (log w - Real.pi / 2 * I))) := by
    rw [cpow_def_of_ne_zero (fun h => by simp [h] at hre), hr,
      log_ofReal_mul hn' (mul_ne_zero (neg_ne_zero.2 I_ne_zero) hw0), h3,
      Real.log_mul (by positivity) (by positivity), ← natCast_log]
    push_cast; ring_nf
  have h5 : (n : ℂ) ^ (-((p + 1 : ℝ) : ℂ)) = exp (-((p : ℂ) + 1) * log n) := by
    rw [cpow_def_of_ne_zero hn0]; push_cast; ring_nf
  have h6 : exp ((p + 1) * log w) *
      exp (-((p : ℂ) + 1) * (Real.log (2 * Real.pi) + log n + (log w - Real.pi / 2 * I))) =
      exp ((p + 1) * (Real.pi / 2 * I - Real.log (2 * Real.pi))) *
        exp (-((p : ℂ) + 1) * log n) := by
    rw [← exp_add, ← exp_add]; ring_nf
  rw [h2, h4, h5, medConst]
  linear_combination (2 * exp (2 * Real.pi * I * n * w) * Gamma (p + 1)) * h6

end MathlibExt.MedianSum
