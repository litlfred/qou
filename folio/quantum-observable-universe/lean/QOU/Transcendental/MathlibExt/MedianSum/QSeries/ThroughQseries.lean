import QOU.Transcendental.MathlibExt.MedianSum.QSeries.ThroughEq

/-!
# The mean of the two ray integrals of a `q`-series: `through_qseries`

A step of `QSeries`.

Archimedean step: T2 through_qseries
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The integral over the part of the ray beyond `w`, for a `q`-series. -/
theorem through_qseries {G : ℂ → ℂ} {c : ℕ → ℂ} (hc : QCoeff c)
    (hG : ∀ t : ℂ, 0 < t.im → HasSum (fun n : ℕ => c n * exp (2 * Real.pi * I * n * t)) (G t))
    {p : ℝ} (hp : 0 < p) {w : ℂ} (hw : 0 < w.im) :
    2 * (exp ((p + 1) * log w) * ∫ s in Ioi (0 : ℝ), G ((1 + s) * w) * (s : ℂ) ^ (p : ℂ)) =
      medConst p * qser c (p + 1) w := by
  set F : ℕ → ℝ → ℂ := fun n s =>
    c n * (exp (2 * Real.pi * I * n * ((1 + s) * w)) * (s : ℂ) ^ (p : ℂ)) with hF
  have him : ∀ s : ℝ, ((1 + (s : ℂ)) * w).im = (1 + s) * w.im := fun s => by
    rw [show (1 : ℂ) + s = ((1 + s : ℝ) : ℂ) by push_cast; rfl, im_ofReal_mul]
  have hmaj : IntegrableOn (fun s : ℝ => s ^ p * Real.exp (-(2 * Real.pi * w.im) * s)) (Ioi 0) :=
    integrableOn_rpow_mul_exp_neg_mul_rpow (p := 1) (s := p)
      (b := 2 * Real.pi * w.im) (by linarith) zero_lt_one (by positivity) |>.congr_fun
      (fun s _ => by simp) measurableSet_Ioi
  have hbd : ∀ n : ℕ, ∀ s ∈ Ioi (0 : ℝ), ‖F n s‖ ≤
      ‖c n‖ * Real.exp (-(2 * Real.pi * w.im * n)) *
        (s ^ p * Real.exp (-(2 * Real.pi * w.im) * s)) := fun n s hs => by
    have hs0 : 0 < s := hs
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp [hF, hc.zero]
    rw [hF]
    simp only
    rw [norm_mul, norm_mul, norm_qexp, him, norm_cpow_eq_rpow_re_of_pos hs0, ofReal_re]
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have h9 : ‖c n‖ * Real.exp (-(2 * Real.pi * w.im * n)) *
        (s ^ p * Real.exp (-(2 * Real.pi * w.im) * s)) = ‖c n‖ *
        (Real.exp (-(2 * Real.pi * w.im * n) + -(2 * Real.pi * w.im) * s) * s ^ p) := by
      rw [Real.exp_add]; ring
    rw [h9]
    gcongr
    have : 0 < Real.pi * w.im * s := by positivity
    nlinarith
  have hmeas : ∀ n, AEStronglyMeasurable (F n) (volume.restrict (Ioi 0)) := fun n => by
    refine ContinuousOn.aestronglyMeasurable (fun s hs => ?_) measurableSet_Ioi
    have hs0 : 0 < s := hs
    have : ContinuousAt (fun s : ℝ => (s : ℂ) ^ (p : ℂ)) s :=
      continuousAt_ofReal_cpow_const _ _ (.inr hs0.ne')
    exact (continuousAt_const.mul (ContinuousAt.mul (by fun_prop) this)).continuousWithinAt
  have hint : ∀ n, IntegrableOn (F n) (Ioi 0) := fun n =>
    (hmaj.const_mul _).mono' (hmeas n) ((ae_restrict_mem measurableSet_Ioi).mono fun s hs => hbd n
        s hs)
  have hsum : Summable fun n => ∫ s in Ioi (0 : ℝ), ‖F n s‖ := by
    refine Summable.of_nonneg_of_le (fun n => integral_nonneg fun s => norm_nonneg _) (fun n => ?_)
      ((hc.summable w.im hw).mul_right
        (∫ s in Ioi (0 : ℝ), s ^ p * Real.exp (-(2 * Real.pi * w.im) * s)))
    rw [← integral_const_mul]
    exact setIntegral_mono_on (hint n).norm (hmaj.const_mul _) measurableSet_Ioi (hbd n)
  have h := hasSum_integral_of_summable_integral_norm hint hsum
  have h1 : ∫ s in Ioi (0 : ℝ), ∑' n, F n s = ∫ s in Ioi (0 : ℝ), G ((1 + s) * w) * (s : ℂ) ^ (p :
      ℂ) := by
    refine setIntegral_congr_fun measurableSet_Ioi fun s hs => ?_
    have hs0 : 0 < s := hs
    have h2 := (hG ((1 + s) * w) (by rw [him]; positivity)).mul_right ((s : ℂ) ^ (p : ℂ))
    simp only [mul_assoc] at h2 ⊢
    simpa only [hF, mul_assoc] using h2.tsum_eq
  rw [h1] at h
  have h3 := (h.mul_left (exp ((p + 1) * log w))).mul_left 2
  rw [← h3.tsum_eq, qser, ← tsum_mul_left]
  refine tsum_congr fun n => ?_
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [hF, hc.zero]
  · rw [hF]
    simp only
    rw [integral_const_mul]
    linear_combination c n * euler_term hp hw hn

end MathlibExt.MedianSum
