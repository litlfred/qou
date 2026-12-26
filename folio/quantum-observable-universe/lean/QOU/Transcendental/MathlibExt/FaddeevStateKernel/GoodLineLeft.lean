import QOU.Transcendental.MathlibExt.FaddeevStateKernel.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateKernel.OneSubExpMulLine

/-!
# `FaddeevStateKernel`, step 3 of 7: `goodLine_left`

One archimedean step per module; the overview is in `FaddeevStateKernel.lean`.

Archimedean step: T2 goodLine_left
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

/-- Lines between the pole `0` and the next poles are good. -/
theorem goodLine_left {b₀ : ℂ} (hb : 0 < b₀.re) {h : ℝ} (h0 : h < 0) (h1 : -b₀.re < h)
    (h2 : -b₀⁻¹.re < h) : GoodLine h b₀ := by
  have hb0 : b₀ ≠ 0 := by rintro rfl; simp at hb
  have ev : ∀ᶠ b : ℂ in 𝓝 b₀, 0 < b.re ∧ (b₀.re - h) / 2 < b.re ∧ b.re < b₀.re + 1 ∧
      -h < b⁻¹.re ∧ |b.im| < |b₀.im| + 1 :=
    (continuous_re.continuousAt.eventually (lt_mem_nhds hb)).and
      ((continuous_re.continuousAt.eventually (lt_mem_nhds (by linarith : (b₀.re - h) / 2 < b₀.re))).and
      ((continuous_re.continuousAt.eventually (gt_mem_nhds (lt_add_one b₀.re))).and
      (((continuous_re.continuousAt.comp (continuousAt_inv₀ hb0)).eventually
        (lt_mem_nhds (by show -h < b₀⁻¹.re; linarith))).and
      ((continuous_abs.comp continuous_im).continuousAt.eventually
        (gt_mem_nhds (lt_add_one |b₀.im|))))))
  constructor
  · obtain ⟨C, hC, hE⟩ := extension_bound_height hb (x₀ := (b₀.re + h) / 2) (x₁ := b₀.re + 1)
      (by linarith) (|b₀.im| + 1)
    obtain ⟨M, hM, hF⟩ := one_sub_expMul_line hb h0.ne (by rw [abs_of_neg h0]; linarith)
    refine ⟨C * (1 + M), by positivity, ?_⟩
    filter_upwards [hE, hF, ev] with b hE hF ⟨e1, e2, e3, e4, e5⟩ y
    obtain ⟨f1, f2⟩ := hF y
    set w : ℂ := h + y * I with hw
    have wr : (w + b).re = h + b.re := by simp [hw]
    have wi : (w + b).im = y + b.im := by simp [hw]
    have e5' := abs_lt.1 e5
    obtain ⟨g1, g2⟩ := hE (w + b) (by rw [wr]; linarith) (by rw [wr]; linarith)
    have hb1 : b ≠ 0 := by rintro rfl; simp at e1
    have key : extension b w = (1 - expMul b w)⁻¹ * extension b (w + b) := by
      rw [extension_add e1 f1, inv_mul_cancel_left₀ f1]
    have hg : gauss b (w + b) = -expMul b w * gauss b w := by
      unfold gauss expMul
      rw [← neg_one_mul, ← exp_pi_mul_I, ← exp_add, ← exp_add]
      refine exp_eq_exp_iff_exists_int.2 ⟨-1, ?_⟩
      push_cast; field_simp; ring
    constructor
    · intro hy
      rw [key, norm_mul]
      have := g1 (by rw [wi]; linarith)
      calc _ ≤ M * C := mul_le_mul f2 this (norm_nonneg _) hM.le
        _ ≤ C * (1 + M) := by nlinarith
    · intro hy
      have h3 := g2 (by rw [wi]; linarith)
      have h4 : ‖(1 - expMul b w)⁻¹ * expMul b w‖ ≤ 1 + M := by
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
  · filter_upwards [ev] with b ⟨e1, e2, e3, e4, e5⟩ y
    have : (h + y * I : ℂ).re = h := by simp
    exact not_pole e1 (by rw [this]; linarith) (by rw [this]; linarith) (by rw [this]; exact h0.ne)

end Complex.Faddeev
