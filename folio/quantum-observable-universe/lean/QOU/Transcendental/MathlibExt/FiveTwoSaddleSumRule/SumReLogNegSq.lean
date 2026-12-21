import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.ReLogNegSqConjOfImPos
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule
import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.SumReflectionOfBranch
import QOU.Core.FiveTwoSaddleSumRule

/-!
# `FiveTwoSaddleSumRule`, step 9 of 11: `sum_re_log_neg_sq`

Split from `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_re_log_neg_sq
-/


namespace FiveTwo

open Complex


/-- **The `Log²` half of the sum rule, evaluated.**

For the 5₂ saddle root configuration — one positive real root `y₃`, one
conjugate pair `y₁`, `conj y₁` — with the Vieta relation `‖y₁‖² · y₃ = 1`:

    Σⱼ Re Log(−yⱼ)² = (3/2)·log²y₃ − 2(θ − π)² − π²,   θ = arg y₁.

The hypothesis `hnorm` is exactly `real_root_mul_normSq` rearranged; it is what
eliminates `‖y₁‖` in favour of the single real algebraic number `y₃`. -/
theorem sum_re_log_neg_sq {y₁ : ℂ} {y₃ : ℝ} (h₁ : 0 < y₁.im) (h₃ : 0 < y₃)
    (hnorm : ‖y₁‖ ^ 2 * y₃ = 1) :
    (Complex.log (-y₁) ^ 2).re + (Complex.log (-(starRingEnd ℂ y₁)) ^ 2).re
        + (Complex.log (-(y₃ : ℂ)) ^ 2).re
      = 3 / 2 * Real.log y₃ ^ 2 - 2 * (Complex.arg y₁ - Real.pi) ^ 2
        - Real.pi ^ 2 := by
  have hy₁ : y₁ ≠ 0 := fun h => absurd (by rw [h]; simp : y₁.im = 0) (ne_of_gt h₁)
  have hnormpos : 0 < ‖y₁‖ := norm_pos_iff.mpr hy₁
  -- `‖y₁‖² = 1/y₃` gives `2·log‖y₁‖ = −log y₃`
  have hlog : 2 * Real.log ‖y₁‖ = -Real.log y₃ := by
    have hsq : ‖y₁‖ ^ 2 = y₃⁻¹ := by
      field_simp at hnorm ⊢
      linarith [hnorm]
    have := congrArg Real.log hsq
    rwa [Real.log_pow, Real.log_inv] at this
  have hlog' : Real.log ‖y₁‖ ^ 2 = Real.log y₃ ^ 2 / 4 := by
    have hL : Real.log ‖y₁‖ = -Real.log y₃ / 2 := by linarith
    rw [hL]; ring
  rw [re_log_neg_sq_of_im_pos h₁, re_log_neg_sq_conj_of_im_pos h₁,
    re_log_neg_sq_of_pos_real h₃, hlog']
  ring


end FiveTwo
