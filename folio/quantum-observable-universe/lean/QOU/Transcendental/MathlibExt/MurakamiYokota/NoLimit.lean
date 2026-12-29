import QOU.Transcendental.MathlibExt.MurakamiYokota.NoLimit.ExistsIrrational

/-!
# A parameter for which the limit does not exist

By the Baire category theorem some irrational `t`, as small as we like, has both behaviours for
infinitely many `N`.

-- Ref: [murakami-h2011] https://arxiv.org/abs/1102.3530 (Thm 1.2)

Archimedean step: T3 limit_fails
-/

set_option autoImplicit false

open Filter Topology
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- **The Murakami-Yokota limit fails for some purely imaginary parameters.** Every neighbourhood of
`0` contains a purely imaginary `u`, not a rational multiple of `πi`, for which
`log |J_N(4₁; exp ((u + 2πi)/N))| / N` has no limit. So the limit of `log J_N / N` does not exist
either, for any choice of the logarithms.

Along one sequence of `N` the sum is at most `3 N`, and along another one it is at least
`e^{N/100}`. The first happens because one factor of the product is extremely small. -/
theorem limit_fails {U : Set ℂ} (hU : U ∈ 𝓝 (0 : ℂ)) :
    ∃ u ∈ U, (∀ r : ℚ, u ≠ Real.pi * Complex.I * r) ∧ u.re = 0 ∧
      (¬ ∃ L : ℝ, Tendsto (fun N : ℕ =>
        Real.log ‖coloredJones41 (Complex.exp ((u + 2 * Real.pi * Complex.I) / N)) N‖ / N)
          atTop (𝓝 L)) ∧
      ¬ ∃ (l : ℕ → ℂ) (L : ℂ), (∀ᶠ N in atTop,
        Complex.exp (l N) = coloredJones41 (Complex.exp ((u + 2 * Real.pi * Complex.I) / N)) N) ∧
          Tendsto (fun N : ℕ => l N / N) atTop (𝓝 L) := by
  have h1 : Tendsto (fun t : ℝ => -(2 * Real.pi * t * Complex.I : ℂ)) (𝓝 0) (𝓝 0) := by
    have : Continuous (fun t : ℝ => -(2 * Real.pi * t * Complex.I : ℂ)) := by fun_prop
    simpa using this.tendsto 0
  obtain ⟨l, r, hlr, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset).1 (h1 hU)
  obtain ⟨t, ht, hti, hc, hl⟩ := exists_irrational (lt_min hlr.2 (by norm_num : (0:ℝ) < 1 / 1000))
    (min_le_right _ _)
  have ht1 : t < 1 / 1000 := ht.2.trans_le (min_le_right _ _)
  set u : ℂ := -(2 * Real.pi * t * Complex.I) with hu
  have hJ : ∀ N : ℕ, 0 < N → ‖coloredJones41 (Complex.exp ((u + 2 * Real.pi * Complex.I) / N)) N‖ =
      |realJones t N| := by
    intro N hN
    rw [hu, coloredJones41_eq_realJones t hN, Complex.norm_real, Real.norm_eq_abs]
  have hno : ¬ ∃ L : ℝ, Tendsto (fun N : ℕ =>
      Real.log ‖coloredJones41 (Complex.exp ((u + 2 * Real.pi * Complex.I) / N)) N‖ / N)
        atTop (𝓝 L) := by
    rintro ⟨L, hL⟩
    have h2 : L ≤ 0 := by
      have h3 : Tendsto (fun N : ℕ => Real.log (3 * N) / N) atTop (𝓝 0) := by
        have h4 := (Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero.comp
          (tendsto_natCast_atTop_atTop.const_mul_atTop (by norm_num : (0 : ℝ) < 3))).mul_const 3
        rw [zero_mul] at h4
        refine h4.congr' ?_
        filter_upwards [eventually_gt_atTop 0] with N hN
        have : (0 : ℝ) < N := by exact_mod_cast hN
        simp only [Function.comp, id]
        field_simp
      by_contra hn
      rw [not_le] at hn
      have h4 := (h3.eventually (gt_mem_nhds (half_pos hn))).and
        ((hL.eventually (lt_mem_nhds (half_lt_self hn))).and (eventually_gt_atTop 0))
      obtain ⟨N, ⟨p, hp, hpN, hpc⟩, h5, h6, h7⟩ := (hc.and_eventually h4).exists
      have hN' : (0 : ℝ) < N := by exact_mod_cast h7
      rw [hJ N h7] at h6
      have h8 := abs_realJones_le ht.1 (by linarith) hp hpN hpc.le
      rcases (abs_nonneg (realJones t N)).eq_or_lt with h9 | h9
      · rw [← h9, Real.log_zero, zero_div] at h6; linarith
      · have h10 := Real.log_le_log h9 h8
        have h11 := div_le_div_of_nonneg_right h10 hN'.le
        linarith
    have h3 : (1 : ℝ) / 100 ≤ L := by
      by_contra hn
      rw [not_le] at hn
      obtain ⟨N, h4, h5, h6⟩ := (hl.and_eventually ((hL.eventually (gt_mem_nhds hn)).and
        (eventually_gt_atTop 0))).exists
      have hN' : (0 : ℝ) < N := by exact_mod_cast h6
      rw [hJ N h6, div_lt_iff₀ hN'] at h5
      have h7 := Real.log_lt_log (Real.exp_pos _) h4
      rw [Real.log_exp] at h7
      linarith
    linarith
  refine ⟨u, hsub ⟨hlr.1.trans ht.1, ht.2.trans_le (min_le_left _ _)⟩, fun r hr => ?_, ?_, hno, ?_⟩
  · refine hti ⟨-r / 2, ?_⟩
    have h2 := congrArg Complex.im hr
    simp [hu] at h2
    have hpi := Real.pi_pos
    push_cast
    have h3 : Real.pi * (2 * t + r) = 0 := by linarith
    rcases mul_eq_zero.1 h3 with h | h
    · exact absurd h hpi.ne'
    · linarith
  · simp [hu]
  · rintro ⟨ℓ, L, h2, h3⟩
    refine hno ⟨L.re, ((Complex.continuous_re.tendsto L).comp h3).congr' ?_⟩
    filter_upwards [h2] with N hN
    rw [← hN, Complex.norm_exp, Real.log_exp]
    simp only [Function.comp]
    rw [← Complex.ofReal_natCast, Complex.div_ofReal_re]

end MathlibExt.MurakamiYokota
