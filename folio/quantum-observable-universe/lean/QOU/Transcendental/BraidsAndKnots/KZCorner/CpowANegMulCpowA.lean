import QOU.Transcendental.BraidsAndKnots.KZCorner

/-!
# `KZCorner`, step 2 of 9: `cpowA_neg_mul_cpowA`

Split from `QOU.Transcendental.BraidsAndKnots.KZCorner` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cpowA_neg_mul_cpowA
-/

namespace QOU.KZ.KZCorner

open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

theorem cpowA_neg_mul_cpowA (X : R) (z : ℂ) : cpowA (-X) z * cpowA X z = 1 := by
  simpa using cpowA_mul_cpowA_neg (-X) z

end QOU.KZ.KZCorner
