import QOU.Transcendental.BraidsAndKnots.KZCorner.CpowANegMulCpowA
import QOU.Transcendental.BraidsAndKnots.KZCorner

/-!
# `KZCorner`, step 3 of 9: `commute_cpowA`

Split from `QOU.Transcendental.BraidsAndKnots.KZCorner` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 commute_cpowA
-/

namespace QOU.KZ.KZCorner

open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem commute_cpowA {X Z : R} (h : Commute X Z) (z : ℂ) : Commute (cpowA X z) Z :=
  (h.smul_left _).exp_left ℂ

end QOU.KZ.KZCorner
