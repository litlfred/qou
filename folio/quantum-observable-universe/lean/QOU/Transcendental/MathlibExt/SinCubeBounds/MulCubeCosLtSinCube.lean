import QOU.Transcendental.MathlibExt.SinCubeBounds.CosLtOneSubSqDivTwoAddPowFourDiv24
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Calculus.MeanValue

/-!
# `SinCubeBounds`, step 3 of 3: `mul_cube_cos_lt_sin_cube`

Split from `QOU.Transcendental.MathlibExt.SinCubeBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mul_cube_cos_lt_sin_cube
-/


namespace MathlibExt

open Real


/-- **`x³·cos x < sin³x` on `(0, π)`.**

For `x ≥ π/2` this is `cos x ≤ 0 < sin³x`.  For `x < π/2` it is the ladder:
`cos x < 1 − x²/2 + x⁴/24 ≤ (1 − x²/6)³` (the last step needing only `x² ≤ 9`),
so `x³cos x < (x − x³/6)³ < sin³x`.

This is `logSinc‴ < 0`, i.e. `logSinc″` is monotone — see the file header. -/
theorem mul_cube_cos_lt_sin_cube {x : ℝ} (hx : 0 < x) (hxpi : x < π) :
    x ^ 3 * Real.cos x < Real.sin x ^ 3 := by
  have hsin : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi hx hxpi
  have hsin3 : 0 < Real.sin x ^ 3 := pow_pos hsin 3
  rcases le_or_gt (π / 2) x with h | h
  · have hcos : Real.cos x ≤ 0 :=
      Real.cos_nonpos_of_pi_div_two_le_of_le h (by linarith [Real.pi_pos])
    nlinarith [pow_pos hx 3]
  · have hx2 : x ≤ 2 := by linarith [Real.pi_le_four]
    have h1 := sub_cube_div_six_lt_sin hx
    have h2 := cos_lt_one_sub_sq_div_two_add_pow_four_div_24 hx
    have hpos : 0 < x - x ^ 3 / 6 := by nlinarith
    have hcube : Real.cos x < (1 - x ^ 2 / 6) ^ 3 := by nlinarith [pow_pos hx 4, pow_pos hx 6]
    have hx3 : (0 : ℝ) < x ^ 3 := pow_pos hx 3
    have hstep : x ^ 3 * Real.cos x < (x - x ^ 3 / 6) ^ 3 := by nlinarith [hcube, hx3]
    have hfin : (x - x ^ 3 / 6) ^ 3 < Real.sin x ^ 3 :=
      pow_lt_pow_left₀ h1 hpos.le (by norm_num)
    linarith


end MathlibExt
