import QOU.Transcendental.MathlibExt.FaddeevStateShift.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateShift.DslopeNeZero

/-!
# `FaddeevStateShift`, step 4 of 5: `extension_strip_bound`

One archimedean step per module; the overview is in `FaddeevStateShift.lean`.

Archimedean step: T2 extension_strip_bound
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

/-- The two bounds of `extension` on the whole strip, for `|Im w| ≥ 1`. -/
theorem extension_strip_bound {b : ℂ} (hb : 0 < b.re) {r : ℝ} (hr0 : 0 < r) (hr1 : r < b.re)
    (hr2 : r < b⁻¹.re) : ∃ C > 0, ∀ w : ℂ, |w.re| ≤ r → 1 ≤ |w.im| →
      (0 ≤ w.im → ‖extension b w‖ ≤ C) ∧ (w.im ≤ 0 → ‖extension b w‖ ≤ C * ‖gauss b w‖) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  obtain ⟨C, hC, hE⟩ := extension_bound_height hb (x₀ := b.re - r) (x₁ := b.re + r)
    (by linarith) |b.im|
  have hE := hE.self_of_nhds
  have hw' : ∀ w : ℂ, |w.re| ≤ r → 1 ≤ |w.im| → 1 - expMul b w ≠ 0 := by
    intro w h1 h2 h
    have hw0 : w ≠ 0 := by rintro rfl; simp at h2; linarith
    have hu : 2 * Real.pi * I * b * w ≠ 0 := mul_ne_zero (mul_ne_zero two_pi_I_ne_zero hb0) hw0
    have hd := dslope_ne_zero hb (h1.trans_lt hr2)
    rw [dslope_of_ne _ hu, slope_def_field, sub_zero, exp_zero] at hd
    refine hd (div_eq_zero_iff.2 (Or.inl ?_))
    unfold expMul at h
    rw [show 2 * Real.pi * I * b * w = w * (2 * Real.pi * I * b) by ring]
    linear_combination -h
  -- the factor `1/(1 − e^{2πi b w})` is bounded
  set R : ℝ := (1 + |b.im| * r) / b.re
  have hK : IsCompact ((Icc (-r) r ×ℂ Icc (-R) R) ∩ {w : ℂ | 1 ≤ |w.im|}) :=
    (isCompact_Icc.reProdIm isCompact_Icc).inter_right
      (isClosed_le continuous_const (continuous_abs.comp continuous_im))
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn (f := fun w => (1 - expMul b w)⁻¹)
    (ContinuousOn.inv₀ (Continuous.continuousOn (by unfold expMul; fun_prop))
      fun w hw => hw' w (abs_le.2 hw.1.1) hw.2)
  have hF : ∀ w : ℂ, |w.re| ≤ r → 1 ≤ |w.im| → ‖(1 - expMul b w)⁻¹‖ ≤ max M 2 := by
    intro w h1 h2
    by_cases hy : |w.im| ≤ R
    · exact (hM w ⟨⟨abs_le.1 h1, abs_le.1 hy⟩, h2⟩).trans (le_max_left _ _)
    refine le_trans ?_ (le_max_right _ _)
    push_neg at hy
    have hn : ‖expMul b w‖ = Real.exp (-(2 * Real.pi * (b.re * w.im + b.im * w.re))) := by
      unfold expMul; rw [norm_exp]; congr 1; simp; ring
    have big : 1 ≤ |b.re * w.im + b.im * w.re| := by
      have k1 : |b.im * w.re| ≤ |b.im| * r := by
        rw [abs_mul]; exact mul_le_mul_of_nonneg_left h1 (abs_nonneg _)
      have k2 : 1 + |b.im| * r ≤ |b.re * w.im| := by
        rw [abs_mul, abs_of_pos hb]
        have : R * b.re = 1 + |b.im| * r := div_mul_cancel₀ _ hb.ne'
        nlinarith
      have := abs_sub_abs_le_abs_sub (b.re * w.im) (-(b.im * w.re))
      rw [abs_neg, sub_neg_eq_add] at this
      linarith
    have pi3 := Real.two_le_pi
    have low : 1 / 2 ≤ ‖1 - expMul b w‖ := by
      rcases le_abs.1 big with hs | hs
      · have : ‖expMul b w‖ ≤ 1 / 2 := by
          rw [hn, Real.exp_neg, one_div]
          exact inv_anti₀ two_pos (by
            have := Real.add_one_le_exp (2 * Real.pi * (b.re * w.im + b.im * w.re)); nlinarith)
        have := norm_sub_norm_le (1 : ℂ) (expMul b w)
        rw [norm_one] at this; linarith
      · have : 2 ≤ ‖expMul b w‖ := by
          rw [hn]
          have := Real.add_one_le_exp (-(2 * Real.pi * (b.re * w.im + b.im * w.re))); nlinarith
        have := norm_sub_norm_le (expMul b w) 1
        rw [norm_one, norm_sub_rev] at this; linarith
    rw [norm_inv]
    exact inv_le_of_inv_le₀ two_pos (by linarith)
  have hM0 : 0 < max M 2 := lt_max_of_lt_right two_pos
  refine ⟨C * (1 + max M 2), by positivity, fun w h1 h2 => ?_⟩
  have f1 := hw' w h1 h2
  have f2 := hF w h1 h2
  have h1' := abs_le.1 h1
  have wr : (w + b).re = w.re + b.re := add_re _ _
  have wi : (w + b).im = w.im + b.im := add_im _ _
  obtain ⟨g1, g2⟩ := hE (w + b) (by rw [wr]; linarith) (by rw [wr]; linarith)
  have key : extension b w = (1 - expMul b w)⁻¹ * extension b (w + b) := by
    rw [extension_add hb f1, inv_mul_cancel_left₀ f1]
  have hg : gauss b (w + b) = -expMul b w * gauss b w := by
    unfold gauss expMul
    rw [← neg_one_mul, ← exp_pi_mul_I, ← exp_add, ← exp_add]
    refine exp_eq_exp_iff_exists_int.2 ⟨-1, ?_⟩
    push_cast; field_simp; ring
  constructor
  · intro hy
    rw [key, norm_mul]
    have := g1 (by rw [wi]; linarith [neg_abs_le b.im])
    calc _ ≤ max M 2 * C := mul_le_mul f2 this (norm_nonneg _) hM0.le
      _ ≤ C * (1 + max M 2) := by nlinarith
  · intro hy
    have h3 := g2 (by rw [wi]; linarith [le_abs_self b.im])
    have h4 : ‖(1 - expMul b w)⁻¹ * expMul b w‖ ≤ 1 + max M 2 := by
      have : (1 - expMul b w)⁻¹ * expMul b w = (1 - expMul b w)⁻¹ - 1 := by field_simp; ring
      rw [this]
      refine (norm_sub_le _ _).trans ?_
      rw [norm_one]; linarith
    rw [key, norm_mul]
    calc _ ≤ ‖(1 - expMul b w)⁻¹‖ * (C * ‖gauss b (w + b)‖) :=
          mul_le_mul_of_nonneg_left h3 (norm_nonneg _)
      _ = C * ‖(1 - expMul b w)⁻¹ * expMul b w‖ * ‖gauss b w‖ := by
          rw [hg, norm_mul, norm_neg, norm_mul]; ring
      _ ≤ _ := by gcongr

end Complex.Faddeev
