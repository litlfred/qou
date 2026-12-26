import QOU.Transcendental.Nuclear.FiveTwoDeformedSaddleBranch.BranchDataOfCurve
import QOU.Nuclear.FiveTwoDeformedSaddle
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# `FiveTwoDeformedSaddleBranch`, step 4 of 4: `exp_branchSum_eq_one`

Split from `QOU.Transcendental.Nuclear.FiveTwoDeformedSaddleBranch` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exp_branchSum_eq_one
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex


/-! ### The sum over the three roots — what the pinning lemma consumes -/

/-- **`exp (Σⱼ branchTerm x yⱼ) = 1` from Vieta alone.**

Strictly weaker hypotheses than three copies of `exp_branchTerm_eq_one`: the
saddle condition is not used. The three products contribute

    (∏ⱼ(−yⱼ))² / [ ∏ⱼ(1−yⱼ) · ∏ⱼ(1−x·yⱼ) · ∏ⱼ(1−yⱼ/x) ]
      = 1 / ( 1 · x · (1/x) ) = 1

with `∏ⱼ(1−yⱼ) = 1` supplied by `prod_one_sub` above.

This is exactly the `hexp` hypothesis of
`QOU.Archimedean.eq_zero_of_continuousOn_of_exp_eq_one`, so along the arc the
sum of the deformed branch integers is pinned by its base-point value — given
continuity, which is that lemma's remaining open input. -/
theorem exp_branchSum_eq_one {x y₁ y₂ y₃ : ℂ} (hx : x ≠ 0)
    (hy₁ : y₁ ≠ 0) (hy₂ : y₂ ≠ 0) (hy₃ : y₃ ≠ 0)
    (ha₁ : (1 : ℂ) - y₁ ≠ 0) (ha₂ : (1 : ℂ) - y₂ ≠ 0) (ha₃ : (1 : ℂ) - y₃ ≠ 0)
    (hb₁ : (1 : ℂ) - x * y₁ ≠ 0) (hb₂ : (1 : ℂ) - x * y₂ ≠ 0) (hb₃ : (1 : ℂ) - x * y₃ ≠ 0)
    (hc₁ : (1 : ℂ) - y₁ / x ≠ 0) (hc₂ : (1 : ℂ) - y₂ / x ≠ 0) (hc₃ : (1 : ℂ) - y₃ / x ≠ 0)
    (h₁ : x * (y₁ + y₂ + y₃) = x ^ 2 + 1)
    (h₂ : x * (y₁ * y₂ + y₁ * y₃ + y₂ * y₃) = x ^ 2 + x + 1)
    (h₃ : y₁ * y₂ * y₃ = 1) :
    Complex.exp (branchTerm x y₁ + branchTerm x y₂ + branchTerm x y₃) = 1 := by
  have hd₁ : x - y₁ ≠ 0 := sub_ne_zero_of_one_sub_div hx hc₁
  have hd₂ : x - y₂ ≠ 0 := sub_ne_zero_of_one_sub_div hx hc₂
  have hd₃ : x - y₃ ≠ 0 := sub_ne_zero_of_one_sub_div hx hc₃
  -- the three Vieta products
  have pA : (1 - y₁) * (1 - y₂) * (1 - y₃) = 1 := prod_one_sub' x y₁ y₂ y₃ (mem_nonZeroDivisors_of_ne_zero hx) h₁ h₂ h₃
  have pB : (1 - x * y₁) * (1 - x * y₂) * (1 - x * y₃) = x := by
    linear_combination (-1 : ℂ) * h₁ + x * h₂ - x ^ 3 * h₃
  have pC : (x - y₁) * (x - y₂) * (x - y₃) = x ^ 2 := by
    linear_combination (-x) * h₁ + h₂ - h₃
  rw [Complex.exp_add, Complex.exp_add,
    exp_branchTerm hx hy₁ ha₁ hb₁ hc₁, exp_branchTerm hx hy₂ ha₂ hb₂ hc₂,
    exp_branchTerm hx hy₃ ha₃ hb₃ hc₃, div_mul_div_comm, div_mul_div_comm,
    div_eq_one_iff_eq (by
      exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero ha₁ hb₁) hd₁)
        (mul_ne_zero (mul_ne_zero ha₂ hb₂) hd₂)) (mul_ne_zero (mul_ne_zero ha₃ hb₃) hd₃))]
  -- `(∏y)²·x³ = ∏(1−y) · ∏(1−x·y) · ∏(x−y) = 1 · x · x²`
  linear_combination ((y₁ * y₂ * y₃ + 1) * x ^ 3) * h₃
    - (((1 - x * y₁) * (1 - x * y₂) * (1 - x * y₃))
        * ((x - y₁) * (x - y₂) * (x - y₃))) * pA
    - ((x - y₁) * (x - y₂) * (x - y₃)) * pB
    - x * pC


end QOU.QBeta.FiveTwoDeformedSaddle
