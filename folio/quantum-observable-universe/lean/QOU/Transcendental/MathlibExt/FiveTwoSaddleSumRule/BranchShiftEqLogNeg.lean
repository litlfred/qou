import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.LogNegOfPosReal
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.SumReflectionOfBranch
import QOU.Core.FiveTwoSaddleSumRule

/-!
# `FiveTwoSaddleSumRule`, step 4 of 11: `branch_shift_eq_log_neg`

Split from `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 branch_shift_eq_log_neg
-/


namespace FiveTwo

open Complex


/-- **The three branch shifts at once.** For a positive real `y₃` and a
conjugate pair `y₁` (upper half-plane), `y₂ = conj y₁`, the shifts
`(−1, +1, +1)` are exactly `Log(−yⱼ)`.

This is the formal statement that the sum rule's `b` carries no free
parameters. -/
theorem branch_shift_eq_log_neg {y₁ y₃ : ℂ} (h₁ : 0 < y₁.im) (h₃im : y₃.im = 0)
    (h₃re : 0 < y₃.re) :
    Complex.log y₁ + (-1 : ℤ) * (Real.pi : ℂ) * Complex.I = Complex.log (-y₁)
      ∧ Complex.log (starRingEnd ℂ y₁) + (1 : ℤ) * (Real.pi : ℂ) * Complex.I
          = Complex.log (-(starRingEnd ℂ y₁))
      ∧ Complex.log y₃ + (1 : ℤ) * (Real.pi : ℂ) * Complex.I = Complex.log (-y₃) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [log_neg_of_im_pos h₁]; push_cast; ring
  · rw [log_neg_of_im_neg (by simpa using h₁)]; push_cast; ring
  · have hy₃ : y₃ = ((y₃.re : ℝ) : ℂ) := by
      apply Complex.ext <;> simp [h₃im]
    rw [hy₃, log_neg_of_pos_real h₃re]
    push_cast
    ring


end FiveTwo
