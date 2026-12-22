import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma.KSqEqHalf
import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma

/-!
# `KashaevCSigma`, step 7 of 8: `abs_cot_saddle_div_two`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevCSigma` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_cot_saddle_div_two
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- **The number `hτ` has to produce.**  `|cot θ*|/2 = √3/2`.

Stated so the target value is explicit in Lean: `hτ` asserts
`|τ_DG(4₁)| = √3/2`, matching Dimofte–Garoufalidis' worked figure-eight example
and proved over `[CommRing R]` in `QOU.BraidsAndKnots.AdjointTorsionSaddlePrefactors`
(`(twoTauDgMu41 ω)² = -3` at the exact saddle root `ω² - ω + 1 = 0`, `θ* = 5π/6`). -/
theorem abs_cot_saddle_div_two :
    |Real.cos (5 * π / 6) / Real.sin (5 * π / 6)| / 2 = Real.sqrt 3 / 2 := by
  rw [cot_five_pi_div_six, abs_neg, abs_of_nonneg (Real.sqrt_nonneg 3)]

end QOU.Knot.FigureEightVolume
