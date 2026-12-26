import QOU.Transcendental.MathlibExt.FaddeevStateKernel.Defs

/-!
# `FaddeevStateKernel`, step 1 of 7: `goodLine_right`

One archimedean step per module; the overview is in `FaddeevStateKernel.lean`.

Archimedean step: T2 goodLine_right
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

/-- Lines to the right of the poles are good. -/
theorem goodLine_right {b₀ : ℂ} (hb : 0 < b₀.re) {h : ℝ} (h0 : 0 < h) : GoodLine h b₀ := by
  have hb0 : b₀ ≠ 0 := by rintro rfl; simp at hb
  constructor
  · obtain ⟨C, hC, hE⟩ := extension_bound hb (x₀ := h) (x₁ := h) h0
    exact ⟨C, hC, hE.mono fun b hE y => by simpa using hE (h + y * I) (by simp) (by simp)⟩
  · filter_upwards [continuous_re.continuousAt.eventually (lt_mem_nhds hb)] with b hbr y
    have hb1 : b ≠ 0 := by rintro rfl; simp at hbr
    have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb1; positivity
    have : (h + y * I : ℂ).re = h := by simp
    exact not_pole hbr (by rw [this]; linarith) (by rw [this]; linarith) (by rw [this]; exact h0.ne')

end Complex.Faddeev
