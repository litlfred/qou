import QOU.Transcendental.MathlibExt.FaddeevStateKernel.Defs

/-!
# `FaddeevStateKernel`, step 2 of 7: `one_sub_expMul_line`

One archimedean step per module; the overview is in `FaddeevStateKernel.lean`.

Archimedean step: T2 one_sub_expMul_line
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

/-- `1 − e^{2πi b w}` stays away from `0` on `Re w = h`, `0 < |h| < Re b⁻¹`, uniformly near `b₀`. -/
theorem one_sub_expMul_line {b₀ : ℂ} (hb : 0 < b₀.re) {h : ℝ} (h0 : h ≠ 0) (h1 : |h| < b₀⁻¹.re) :
    ∃ M > 0, ∀ᶠ b in 𝓝 b₀, ∀ y : ℝ, 1 - expMul b (h + y * I) ≠ 0 ∧
      ‖(1 - expMul b (h + y * I))⁻¹‖ ≤ M := by
  have hb0 : b₀ ≠ 0 := by rintro rfl; simp at hb
  have ev : ∀ᶠ b : ℂ in 𝓝 b₀, b₀.re / 2 < b.re ∧ |h| < b⁻¹.re ∧ |b.im| < |b₀.im| + 1 :=
    (continuous_re.continuousAt.eventually (lt_mem_nhds (half_lt_self hb))).and
      (((continuous_re.continuousAt.comp (continuousAt_inv₀ hb0)).eventually (lt_mem_nhds h1)).and
        ((continuous_abs.comp continuous_im).continuousAt.eventually
          (gt_mem_nhds (lt_add_one |b₀.im|))))
  obtain ⟨r, hr, hrU⟩ := nhds_basis_closedBall.mem_iff.1 ev
  have hne : ∀ b ∈ closedBall b₀ r, ∀ y : ℝ, 1 - expMul b (h + y * I) ≠ 0 := by
    intro b hbU y hE
    obtain ⟨g1, g2, -⟩ := hrU hbU
    have hbr : 0 < b.re := by linarith
    have hb1 : b ≠ 0 := by rintro rfl; simp at hbr
    unfold expMul at hE
    obtain ⟨n, hn⟩ := exp_eq_one_iff.1 (sub_eq_zero.1 hE).symm
    have h3 : (h + y * I : ℂ) = n * b⁻¹ := by
      have : (2 * Real.pi * I : ℂ) ≠ 0 := two_pi_I_ne_zero
      field_simp
      refine mul_left_cancel₀ this ?_
      linear_combination hn
    have h4 : h = n * b⁻¹.re := by
      have := congrArg re h3
      simpa using this
    rcases eq_or_ne n 0 with rfl | hn0
    · exact h0 (by simpa using h4)
    · have : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs hn0
      have hp : 0 < b⁻¹.re := (abs_nonneg h).trans_lt g2
      rw [h4, abs_mul, abs_of_pos hp] at g2
      nlinarith
  set R : ℝ := (1 + (|b₀.im| + 1) * |h|) / (b₀.re / 2)
  obtain ⟨M, hM⟩ := ((isCompact_closedBall b₀ r).prod
    (isCompact_Icc (a := -R) (b := R))).exists_bound_of_continuousOn
    (f := fun p : ℂ × ℝ => (1 - expMul p.1 (h + p.2 * I))⁻¹) (by
      refine ContinuousOn.inv₀ (Continuous.continuousOn (by unfold expMul; fun_prop)) ?_
      rintro ⟨b, y⟩ ⟨hbU, -⟩
      exact hne b hbU y)
  refine ⟨max M 2, lt_max_of_lt_right two_pos, ?_⟩
  filter_upwards [closedBall_mem_nhds b₀ hr] with b hbU y
  refine ⟨hne b hbU y, ?_⟩
  obtain ⟨g1, -, g3⟩ := hrU hbU
  by_cases hy : |y| ≤ R
  · exact (hM (b, y) ⟨hbU, abs_le.1 hy⟩).trans (le_max_left _ _)
  refine le_trans ?_ (le_max_right _ _)
  push_neg at hy
  have hn : ‖expMul b (h + y * I)‖ = Real.exp (-(2 * Real.pi * (b.re * y + b.im * h))) := by
    unfold expMul; rw [norm_exp]; congr 1; simp; ring
  have big : 1 ≤ |b.re * y + b.im * h| := by
    have k1 : |b.im * h| ≤ (|b₀.im| + 1) * |h| := by
      rw [abs_mul]; exact mul_le_mul_of_nonneg_right g3.le (abs_nonneg _)
    have k2 : 1 + (|b₀.im| + 1) * |h| ≤ |b.re * y| := by
      rw [abs_mul, abs_of_pos (by linarith : 0 < b.re)]
      have : R * (b₀.re / 2) = 1 + (|b₀.im| + 1) * |h| := div_mul_cancel₀ _ (by positivity)
      nlinarith [abs_nonneg y]
    have := abs_sub_abs_le_abs_sub (b.re * y) (-(b.im * h))
    rw [abs_neg, sub_neg_eq_add] at this
    linarith
  have pi3 := Real.two_le_pi
  have low : 1 / 2 ≤ ‖1 - expMul b (h + y * I)‖ := by
    rcases le_abs.1 big with hs | hs
    · have : ‖expMul b (h + y * I)‖ ≤ 1 / 2 := by
        rw [hn, Real.exp_neg, one_div]
        exact inv_anti₀ two_pos (by
          have := Real.add_one_le_exp (2 * Real.pi * (b.re * y + b.im * h)); nlinarith)
      have := norm_sub_norm_le (1 : ℂ) (expMul b (h + y * I))
      rw [norm_one] at this; linarith
    · have : 2 ≤ ‖expMul b (h + y * I)‖ := by
        rw [hn]
        have := Real.add_one_le_exp (-(2 * Real.pi * (b.re * y + b.im * h))); nlinarith
      have := norm_sub_norm_le (expMul b (h + y * I)) 1
      rw [norm_one, norm_sub_rev] at this; linarith
  rw [norm_inv]
  exact inv_le_of_inv_le₀ two_pos (by linarith)

end Complex.Faddeev
