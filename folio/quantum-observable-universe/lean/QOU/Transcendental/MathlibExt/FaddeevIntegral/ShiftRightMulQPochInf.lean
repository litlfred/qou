/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralMulQPochInf
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExistsLineBelow
import QOU.Transcendental.MathlibExt.FaddeevIntegral.StripValueEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.QPochInfExpMulStep
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulInvAdd

/-!
# Agreement with the products in the right half plane

Archimedean step: T3 `shiftRight_mul_qPochInf`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- Agreement with the products in the right half plane. -/
theorem shiftRight_mul_qPochInf (hb : 0 < b.re) (hi : 0 < b.im) (n : ℕ) : ∀ w : ℂ, InStripAfter n b w →
    shiftRight n b w * qPochInf (expMul b w) (nome b) = qPochInf (dualNome b * expMul b⁻¹ w) (dualNome b) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  induction n with
  | zero =>
    intro w h
    obtain ⟨c, h2, h3⟩ := exists_lineBelow hb
    have h0 : 0 < w.re := by simpa using h.1
    have h1 : w.re < b.re + b⁻¹.re := by have := h.2; simpa only [Nat.cast_zero, zero_mul, sub_zero] using this
    simp only [shiftRight, Nat.cast_zero, zero_mul, sub_zero, Finset.range_zero, Finset.prod_empty, mul_one]
    rw [stripValue_eq h2 h3 h0 h1]; exact expNegIntegral_mul_qPochInf h2 h3 hi h0 h1
  | succ n ih =>
    intro w h
    have h1 : InStripAfter n b (w - b) := by
      unfold InStripAfter at *; rw [sub_re]; push_cast at h; constructor <;> linarith [h.1, h.2]
    have h2 := ih _ h1
    have h3 := qPochInf_expMul_step hb hi (w - b)
    have h4 := expMul_inv_add hb0 (w - b)
    rw [sub_add_cancel] at h3 h4
    rw [← h4] at h2
    rw [← h2, h3]
    unfold shiftRight
    rw [Finset.prod_range_succ']
    have e1 : w - (n + 1 : ℕ) * b = w - b - n * b := by push_cast; ring
    have e2 : w - ((0 : ℕ) + 1) * b = w - b := by push_cast; ring
    have e3 : ∀ j : ℕ, w - ((j + 1 : ℕ) + 1) * b = w - b - (j + 1) * b := fun j => by push_cast; ring
    rw [e1, e2]; simp_rw [e3]; ring

end Complex.Faddeev
