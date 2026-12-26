import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity.UtildeAtCbrtTwo
import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity

/-!
# `DLadderRadiusAlgebraicity`, step 8 of 11: `utilde_sq`

Split from `QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 utilde_sq
-/

namespace QOU.QBeta.DLadderRadiusAlgebraicity

open Real

/-- `ũ(t)² = (t−2)²(t²−1)/t²` — the square is rational in `t`, which is what makes
the radius algebraic of degree ≤ 12. -/
theorem utilde_sq {t : ℝ} (ht : 1 ≤ t) :
    utilde t ^ 2 = (t - 2) ^ 2 * (t ^ 2 - 1) / t ^ 2 := by
  have ht0 : t ≠ 0 := by positivity
  have hs : (0:ℝ) ≤ t ^ 2 - 1 := by nlinarith
  simp only [utilde, div_pow, mul_pow, Real.sq_sqrt hs]

end QOU.QBeta.DLadderRadiusAlgebraicity
