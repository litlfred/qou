/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.TailBound

/-!
# Bounds of the reciprocal far up and far down any vertical strip

Archimedean step: T3 `recip_tail`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

theorem gauss_reflect {b : ℂ} (w : ℂ) : gauss b (b + b⁻¹ - w) = gauss b w := by
  unfold gauss; congr 1; ring

/-- **Bounds on any vertical strip** for the reciprocal. -/
theorem recip_tail {b₀ : ℂ} (hb : 0 < b₀.re) (x₀ x₁ : ℝ) : ∃ C > 0, ∃ Y : ℝ, ∀ᶠ b in 𝓝 b₀, ∀ w : ℂ,
    x₀ ≤ w.re → w.re ≤ x₁ → (Y ≤ w.im → ‖recip b w‖ ≤ C) ∧ (w.im ≤ -Y → ‖recip b w‖ * ‖gauss b w‖ ≤ C) := by
  have hb0 := ne_zero_of_re_pos hb
  have hQ : ContinuousAt (fun b : ℂ => b + b⁻¹) b₀ := continuousAt_id.add (continuousAt_inv₀ hb0)
  set Q := b₀ + b₀⁻¹ with hQd
  have h1 : ∀ᶠ b : ℂ in 𝓝 b₀, dist (b + b⁻¹) Q < 1 := hQ.eventually (Metric.ball_mem_nhds _ one_pos)
  obtain ⟨C, hC, Y, h2⟩ := extension_tail hb (Q.re - 1 - x₁) (Q.re + 1 - x₀)
  refine ⟨C, hC, Y + |Q.im| + 1, ?_⟩
  filter_upwards [h1, h2] with b h1 h2 w a1 a2
  rw [dist_eq_norm] at h1
  have r1 := abs_lt.1 ((abs_re_le_norm _).trans_lt h1)
  have r2 := abs_lt.1 ((abs_im_le_norm _).trans_lt h1)
  rw [sub_re] at r1
  rw [sub_im] at r2
  have r3 := neg_abs_le Q.im
  have r4 := le_abs_self Q.im
  obtain ⟨u1, u2⟩ := h2 (b + b⁻¹ - w) (by rw [sub_re]; linarith) (by rw [sub_re]; linarith)
  have hg := norm_pos_iff.2 (gauss_ne_zero b w)
  rw [recip, norm_div]
  refine ⟨fun h => ?_, fun h => ?_⟩
  · have := u2 (by rw [sub_im]; linarith)
    rwa [gauss_reflect, ← div_le_iff₀ hg] at this
  · rw [div_mul_cancel₀ _ hg.ne']
    exact u1 (by rw [sub_im]; linarith)

end Complex.Faddeev
