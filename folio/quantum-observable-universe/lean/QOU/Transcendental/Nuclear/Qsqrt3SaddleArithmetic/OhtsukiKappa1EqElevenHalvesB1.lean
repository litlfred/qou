import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic.LaplaceB1SaddleMemQsqrt3
import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic

/-!
# `Qsqrt3SaddleArithmetic`, step 9 of 13: `ohtsukiKappa1_eq_eleven_halves_b1`

Split from `QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ohtsukiKappa1_eq_eleven_halves_b1
-/

namespace QOU.QBeta.Qsqrt3Saddle

open Real

/-- **`κ₁ = (11/2)·b₁`.** The Euler–Maclaurin sum-vs-integral correction multiplies
    the naive integral-Laplace saddle `b₁ = √3π/54` by exactly `11/2`. Pure algebra
    over the certified `laplaceB1_at_saddle` value. -/
theorem ohtsukiKappa1_eq_eleven_halves_b1 :
    ohtsukiKappa1
      = (11 / 2) * laplaceB1 (-2 * Real.sqrt 3 * π) (-8 * π ^ 2)
          (-16 * Real.sqrt 3 * π ^ 3) := by
  rw [ohtsukiKappa1, laplaceB1_at_saddle]; ring

end QOU.QBeta.Qsqrt3Saddle
