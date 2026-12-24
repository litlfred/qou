/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.Shift

/-!
# The factor `e^{2πi b w}` is small high up and large low down

Archimedean step: T3 `expMul_tail`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

theorem norm_expMul (b w : ℂ) : ‖expMul b w‖ = Real.exp (-(2 * Real.pi * (w * b).im)) := by
  rw [expMul, norm_exp]; congr 1
  rw [show w * (2 * Real.pi * I * b) = ((2 * Real.pi : ℝ) : ℂ) * ((w * b) * I) by push_cast; ring, re_ofReal_mul, mul_I_re]
  ring

/-- On a vertical strip, uniformly for `b` near `b₀`. -/
theorem expMul_tail {b₀ : ℂ} (hb : 0 < b₀.re) (x₀ x₁ : ℝ) : ∃ Y : ℝ, ∀ᶠ b in 𝓝 b₀, ∀ w : ℂ, x₀ ≤ w.re → w.re ≤ x₁ →
    (Y ≤ w.im → ‖expMul b w‖ ≤ 1 / 2) ∧ (w.im ≤ -Y → 2 ≤ ‖expMul b w‖) := by
  set M := |x₀| + |x₁| with hM
  set K := |b₀.im| + 1 with hK
  set ρ := b₀.re / 2 with hρ
  have hρ0 : 0 < ρ := by positivity
  refine ⟨(M * K + 1) / ρ, ?_⟩
  have h1 : ∀ᶠ b : ℂ in 𝓝 b₀, ρ < b.re := continuous_re.continuousAt.eventually (lt_mem_nhds (by rw [hρ]; linarith))
  have h2 : ∀ᶠ b : ℂ in 𝓝 b₀, |b.im| < K :=
    (continuous_im.abs).continuousAt.eventually (gt_mem_nhds (by simp [hK]))
  have hM0 : 0 ≤ M := by positivity
  have he : Real.exp (-1) ≤ 1 / 2 := by
    rw [Real.exp_neg, inv_le_comm₀ (Real.exp_pos _) (by norm_num)]; linarith [Real.add_one_le_exp (1 : ℝ)]
  filter_upwards [h1, h2] with b h1 h2 w hw0 hw1
  have hY : (M * K + 1) / ρ * ρ = M * K + 1 := by field_simp
  have hw : |w.re| ≤ M := by
    rw [abs_le]; constructor <;> rw [hM] <;> [have := neg_abs_le x₀; have := le_abs_self x₁] <;>
      [have h' := abs_nonneg x₁; have h' := abs_nonneg x₀] <;> linarith
  have hmix : |w.re * b.im| ≤ M * K := by
    rw [abs_mul]; exact mul_le_mul hw h2.le (abs_nonneg _) hM0
  have hmix' := abs_le.1 hmix
  have hpi := Real.two_le_pi
  have hY0 : 0 < (M * K + 1) / ρ := by positivity
  rw [norm_expMul, mul_im]
  refine ⟨fun h => ?_, fun h => ?_⟩
  · refine (Real.exp_le_exp.2 ?_).trans he
    have : 1 ≤ w.re * b.im + w.im * b.re := by nlinarith
    nlinarith
  · have : w.re * b.im + w.im * b.re ≤ -1 := by nlinarith
    have h3 : (1 : ℝ) ≤ -(2 * Real.pi * (w.re * b.im + w.im * b.re)) := by nlinarith
    linarith [Real.add_one_le_exp (-(2 * Real.pi * (w.re * b.im + w.im * b.re)))]

end Complex.Faddeev
