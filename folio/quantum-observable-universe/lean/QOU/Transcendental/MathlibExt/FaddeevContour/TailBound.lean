/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.ExpMulTail
import QOU.Transcendental.MathlibExt.FaddeevContour.RecipShift

/-!
# Bounds of `extension b` far up and far down any vertical strip

Archimedean step: T3 `extension_tail`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

/-- **Bounds on any vertical strip**, away from the real axis and locally uniform in `b`. -/
theorem extension_tail {b₀ : ℂ} (hb : 0 < b₀.re) (x₀ x₁ : ℝ) : ∃ C > 0, ∃ Y : ℝ, ∀ᶠ b in 𝓝 b₀, ∀ w : ℂ,
    x₀ ≤ w.re → w.re ≤ x₁ → (Y ≤ w.im → ‖extension b w‖ ≤ C) ∧ (w.im ≤ -Y → ‖extension b w‖ ≤ C * ‖gauss b w‖) := by
  set ρ := b₀.re / 2 with hρ
  have hρ0 : 0 < ρ := by positivity
  have hb1 : ∀ᶠ b : ℂ in 𝓝 b₀, ρ < b.re := continuous_re.continuousAt.eventually (lt_mem_nhds (by rw [hρ]; linarith))
  have hb2 : ∀ᶠ b : ℂ in 𝓝 b₀, b.re < 3 * ρ := continuous_re.continuousAt.eventually (gt_mem_nhds (by rw [hρ]; linarith))
  have hb3 : ∀ᶠ b : ℂ in 𝓝 b₀, |b.im| < |b₀.im| + 1 := (continuous_im.abs).continuousAt.eventually (gt_mem_nhds (by simp))
  have key : ∀ k : ℕ, ∀ x₀ x₁ : ℝ, 0 < x₀ + k * ρ → ∃ C > 0, ∃ Y : ℝ, ∀ᶠ b in 𝓝 b₀, ∀ w : ℂ, x₀ ≤ w.re → w.re ≤ x₁ →
      (Y ≤ w.im → ‖extension b w‖ ≤ C) ∧ (w.im ≤ -Y → ‖extension b w‖ ≤ C * ‖gauss b w‖) := by
    intro k
    induction k with
    | zero =>
      intro x₀ x₁ h
      obtain ⟨C, hC, h1⟩ := extension_bound hb (x₀ := x₀) (x₁ := x₁) (by simpa using h)
      exact ⟨C, hC, 0, h1.mono fun b h1 w a1 a2 => ⟨(h1 w a1 a2).1, fun h => (h1 w a1 a2).2 (by simpa using h)⟩⟩
    | succ k ih =>
      intro x₀ x₁ h
      obtain ⟨C, hC, Y, h1⟩ := ih (x₀ + ρ) (x₁ + 3 * ρ) (by push_cast at h; linarith)
      obtain ⟨Y', h2⟩ := expMul_tail hb x₀ x₁
      refine ⟨2 * C, by positivity, max Y' (Y + (|b₀.im| + 1)), ?_⟩
      filter_upwards [h1, h2, hb1, hb2, hb3] with b h1 h2 hb1 hb2 hb3 w a1 a2
      have hbr : 0 < b.re := hρ0.trans hb1
      obtain ⟨u1, u2⟩ := h1 (w + b) (by rw [add_re]; linarith) (by rw [add_re]; linarith)
      have hi := abs_lt.1 hb3
      refine ⟨fun hY => ?_, fun hY => ?_⟩
      · have h3 := (h2 w a1 a2).1 ((le_max_left _ _).trans hY)
        have h4 := u1 (by rw [add_im]; linarith [(le_max_right Y' (Y + (|b₀.im| + 1))).trans hY])
        have h5 : 1 / 2 ≤ ‖1 - expMul b w‖ := by
          have := norm_sub_norm_le (1 : ℂ) (expMul b w); rw [norm_one] at this; linarith
        have h6 : 1 - expMul b w ≠ 0 := norm_pos_iff.1 (by linarith)
        rw [extension_add hbr h6, norm_mul] at h4
        nlinarith [norm_nonneg (extension b w)]
      · have h3 := (h2 w a1 a2).2 (by linarith [le_max_left Y' (Y + (|b₀.im| + 1))])
        have h4 := u2 (by rw [add_im]; linarith [le_max_right Y' (Y + (|b₀.im| + 1))])
        have h5 : ‖expMul b w‖ / 2 ≤ ‖1 - expMul b w‖ := by
          have := norm_sub_norm_le (expMul b w) (1 : ℂ); rw [norm_one, norm_sub_rev] at this; linarith
        have h6 : 1 - expMul b w ≠ 0 := norm_pos_iff.1 (by linarith)
        rw [extension_add hbr h6, gauss_step (ne_zero_of_re_pos hbr) (Or.inl rfl), norm_mul, norm_mul, norm_neg] at h4
        have h7 : 0 < ‖expMul b w‖ := by linarith
        refine le_of_mul_le_mul_left ?_ h7
        nlinarith [mul_le_mul_of_nonneg_right h5 (norm_nonneg (extension b w))]
  obtain ⟨k, hk⟩ := exists_nat_gt (-x₀ / ρ)
  exact key k x₀ x₁ (by rw [div_lt_iff₀ hρ0] at hk; linarith)

end Complex.Faddeev
