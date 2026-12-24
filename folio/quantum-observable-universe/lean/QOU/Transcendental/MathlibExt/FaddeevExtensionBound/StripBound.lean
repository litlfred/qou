import QOU.Transcendental.MathlibExt.FaddeevStateIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyFaddeev
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormIntegrandLe
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralHeight
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueAdd
import QOU.Transcendental.MathlibExt.FaddeevExtensionBound.FaddeevIntegralBound
import QOU.Transcendental.MathlibExt.FaddeevExtensionBound.ExtensionEqExp

/-!
# `FaddeevExtensionBound`, step 3 of 6: `strip_bound`

One archimedean step per module; the overview is in `FaddeevExtensionBound.lean`.

Archimedean step: T2 strip_bound
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- The strip bound, above and below: `‖extension b w‖ ≤ C` for `Im w ≥ −Y` and
`‖extension b w‖ ≤ C ‖gauss b w‖` for `Im w ≤ Y`. -/
theorem strip_bound {b₀ : ℂ} (hb : 0 < b₀.re) {δ : ℝ} (hδ : 0 < δ) (Y : ℝ) :
    ∃ C, ∀ᶠ b in 𝓝 b₀, ∀ w : ℂ, δ ≤ w.re → w.re + δ ≤ b.re + b⁻¹.re →
      (-Y ≤ w.im → ‖extension b w‖ ≤ C) ∧ (w.im ≤ Y → ‖extension b w‖ ≤ C * ‖gauss b w‖) := by
  have hb0 : b₀ ≠ 0 := by rintro rfl; simp at hb
  obtain ⟨c, g, g', hE⟩ := extension_eq_exp hb
  have hQc : ContinuousAt (fun b : ℂ => (b + b⁻¹).im) b₀ :=
    continuous_im.continuousAt.comp (continuousAt_id.add (continuousAt_inv₀ hb0))
  obtain ⟨C, hC⟩ := faddeevIntegral_bound g g' hδ (|Y| + |(b₀ + b₀⁻¹).im| + 1)
  refine ⟨Real.exp C, ?_⟩
  filter_upwards [hC, hE, g.eventually, hQc.eventually (Metric.ball_mem_nhds _ one_pos)]
    with b hC hE k hQ w h1 h2
  have hbr := k.2.1
  have hb1 : b ≠ 0 := by rintro rfl; simp at hbr
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb1; positivity
  have aY := le_abs_self Y
  have aQ := abs_nonneg (b₀ + b₀⁻¹).im
  constructor
  · intro h3
    rw [hE w (by linarith) (by linarith), norm_exp]
    refine Real.exp_le_exp.2 (((le_abs_self _).trans (abs_re_le_norm _)).trans ?_)
    rw [norm_neg]
    exact hC w h1 h2 (by linarith)
  · intro h3
    have hv : (b + b⁻¹ - w).re = b.re + b⁻¹.re - w.re := by simp
    have hvi : (b + b⁻¹ - w).im = (b + b⁻¹).im - w.im := by simp
    have hQ' : |(b + b⁻¹).im - (b₀ + b₀⁻¹).im| < 1 := by simpa [Real.dist_eq] using hQ
    have hQ1 := abs_lt.1 hQ'
    have hQ2 := neg_abs_le (b₀ + b₀⁻¹).im
    have pole : ∀ v : ℂ, 0 < v.re → ∀ m n : ℕ, v * b ≠ -(m + n * (b * b)) := by
      intro v hv m n h
      have h2 : v = -(m * b⁻¹ + n * b) := by
        refine mul_right_cancel₀ hb1 (h.trans ?_); field_simp
      have h3 := congrArg re h2
      have h5 : (-(m * b⁻¹ + n * b)).re = -(m * b⁻¹.re + n * b.re) := by simp
      rw [h5] at h3
      have : 0 ≤ m * b⁻¹.re + n * b.re := by positivity
      linarith
    have hinv := extension_mul_extension hbr (pole w (by linarith))
      (pole (b + b⁻¹ - w) (by rw [hv]; linarith))
    have hI := hC (b + b⁻¹ - w) (by rw [hv]; linarith) (by rw [hv]; linarith)
      (by rw [hvi]; linarith)
    rw [hE (b + b⁻¹ - w) (by rw [hv]; linarith) (by rw [hv]; linarith)] at hinv
    rw [← hinv, norm_mul, norm_exp, mul_left_comm, ← Real.exp_add]
    refine le_mul_of_one_le_right (norm_nonneg _) (Real.one_le_exp ?_)
    have := (abs_le.1 ((abs_re_le_norm _).trans hI)).2
    rw [neg_re]; linarith

end Complex.Faddeev
