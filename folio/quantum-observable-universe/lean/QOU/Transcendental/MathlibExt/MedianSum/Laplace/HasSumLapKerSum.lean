import QOU.Transcendental.MathlibExt.MedianSum.Laplace.LapMonomial

/-!
# The Laplace integral of a kernel sum: `hasSum_lap_kerSum`

A step of `Laplace`.

Archimedean step: T2 hasSum_lap_kerSum
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- **Term by term**: the Laplace integral of a kernel sum over the tower `iλm`. -/
theorem hasSum_lap_kerSum {b : ℕ → ℂ} (hb0 : b 0 = 0) {lam : ℝ} (hl : 0 < lam) {R : ℂ → ℂ} {ℓ : ℕ}
    (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (ℓ + 1)) {θ : ℝ} {w : ℂ}
    (hw : 0 < (exp (θ * I) / w).re) {C : ℝ}
    (hR : ∀ t : ℝ, 0 < t → ‖R (t * (exp (θ * I) / I))‖ ≤ C * t ^ ℓ)
    (hRc : ContinuousOn (fun t : ℝ => R (t * (exp (θ * I) / I))) (Ioi 0))
    (hk : ContinuousOn (fun t : ℝ => kerSum b (I * lam) R (t * exp (θ * I))) (Ioi 0)) :
    IntegrableOn (lapIntg (kerSum b (I * lam) R) θ w) (Ioi 0) ∧
      HasSum (fun m : ℕ => w⁻¹ * ∫ t in Ioi (0 : ℝ),
        lapIntg (fun u => b m / (I * lam * m) * R (u / (I * lam * m))) θ w t)
        (lap (kerSum b (I * lam) R) θ w) := by
  set e := exp (θ * I) with he
  set a := e / w with ha
  have hen : ‖e‖ = 1 := norm_exp_ofReal_mul_I θ
  set F : ℕ → ℝ → ℂ := fun m =>
    lapIntg (fun u => b m / (I * lam * m) * R (u / (I * lam * m))) θ w with hF
  have harg : ∀ m : ℕ, ∀ t : ℝ, (t * e / (I * lam * m) : ℂ) = ((t / (lam * m) : ℝ) : ℂ) * (e / I) :=
    fun m t => by push_cast; rw [div_mul_div_comm]; congr 1; ring
  have hbd : ∀ m : ℕ, ∀ t ∈ Ioi (0 : ℝ), ‖F m t‖ ≤ C / lam ^ (ℓ + 1) *
      (‖b m‖ / (m : ℝ) ^ (ℓ + 1)) * (Real.exp (-(a.re * t)) * t ^ ℓ) := fun m t ht => by
    have ht' : 0 < t := ht
    rcases Nat.eq_zero_or_pos m with rfl | h0
    · simp [hF, lapIntg, hb0]
    have hm : (0 : ℝ) < m := by exact_mod_cast h0
    simp only [hF, lapIntg]
    rw [← he, ← ha, harg, norm_mul, norm_mul, hen, mul_one, norm_exp, neg_re, re_mul_ofReal,
        norm_mul,
      norm_div, norm_mul, norm_mul, norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg hl.le,
      Complex.norm_natCast]
    calc _ ≤ Real.exp (-(a.re * t)) * (‖b m‖ / (lam * m) * (C * (t / (lam * m)) ^ ℓ)) := by
          gcongr; exact hR _ (by positivity)
      _ = _ := by rw [div_pow, mul_pow, pow_succ, pow_succ]; field_simp
  have hmeas : ∀ m, AEStronglyMeasurable (F m) (volume.restrict (Ioi 0)) := fun m => by
    rcases Nat.eq_zero_or_pos m with rfl | h0
    · have : F 0 = 0 := by funext t; simp [hF, lapIntg, hb0]
      rw [this]; exact aestronglyMeasurable_zero
    have hm : (0 : ℝ) < m := by exact_mod_cast h0
    refine ContinuousOn.aestronglyMeasurable ?_ measurableSet_Ioi
    simp only [hF]
    refine ((by fun_prop : Continuous fun t : ℝ => exp (-(exp (θ * I) / w * t))).continuousOn.mul
      (continuousOn_const.mul ?_)).mul continuousOn_const
    have h1 : ContinuousOn (fun t : ℝ => R (((t / (lam * m) : ℝ) : ℂ) * (e / I))) (Ioi 0) :=
      hRc.comp (f := fun t : ℝ => t / (lam * m)) (by fun_prop) fun t ht => by
        have ht' : 0 < t := ht
        show 0 < t / (lam * m); positivity
    refine h1.congr fun t _ => ?_
    simp only [← he, harg]
  have hi := integrable_pow_mul_exp hw ℓ
  have hint : ∀ m, IntegrableOn (F m) (Ioi 0) := fun m =>
    (hi.const_mul _).mono' (hmeas m) ((ae_restrict_mem measurableSet_Ioi).mono fun t ht => hbd m t
        ht)
  have hs1 : Summable fun m : ℕ => C / lam ^ (ℓ + 1) * (‖b m‖ / (m : ℝ) ^ (ℓ + 1)) := hb.mul_left _
  have hsum : Summable fun m => ∫ t in Ioi (0 : ℝ), ‖F m t‖ := by
    refine Summable.of_nonneg_of_le (fun m => integral_nonneg fun s => norm_nonneg _) (fun m => ?_)
      (hs1.mul_right (∫ t in Ioi (0 : ℝ), Real.exp (-(a.re * t)) * t ^ ℓ))
    rw [← integral_const_mul]
    exact setIntegral_mono_on (hint m).norm (hi.const_mul _) measurableSet_Ioi (hbd m)
  have hpt : ∀ t ∈ Ioi (0 : ℝ), HasSum (fun m => F m t) (lapIntg (kerSum b (I * lam) R) θ w t) :=
    fun t ht => by
      have h1 : Summable fun m => F m t := Summable.of_norm_bounded (hs1.mul_right _)
        fun m => hbd m t ht
      have h2 := h1.hasSum
      convert h2 using 1
      simp only [hF, lapIntg, kerSum]
      rw [tsum_mul_right, tsum_mul_left]
  constructor
  · refine (hi.const_mul (∑' m : ℕ, C / lam ^ (ℓ + 1) * (‖b m‖ / (m : ℝ) ^ (ℓ + 1)))).mono' ?_
      ((ae_restrict_mem measurableSet_Ioi).mono fun t ht => ?_)
    · refine ContinuousOn.aestronglyMeasurable ?_ measurableSet_Ioi
      exact ((by fun_prop : Continuous fun t : ℝ =>
        exp (-(exp (θ * I) / w * t))).continuousOn.mul hk).mul continuousOn_const
    · rw [← (hpt t ht).tsum_eq, ← tsum_mul_right]
      exact tsum_of_norm_bounded (hs1.mul_right _).hasSum fun m => hbd m t ht
  · have h1 := hasSum_integral_of_summable_integral_norm hint hsum
    have h2 : ∫ t in Ioi (0 : ℝ), ∑' m, F m t =
        ∫ t in Ioi (0 : ℝ), lapIntg (kerSum b (I * lam) R) θ w t :=
      setIntegral_congr_fun measurableSet_Ioi fun t ht => (hpt t ht).tsum_eq
    rw [h2] at h1
    exact h1.mul_left _

end MathlibExt.MedianSum
