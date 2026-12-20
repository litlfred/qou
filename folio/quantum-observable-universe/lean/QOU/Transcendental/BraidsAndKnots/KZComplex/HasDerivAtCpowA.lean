import QOU.Transcendental.BraidsAndKnots.KZComplex.GaugeCseries
import QOU.Transcendental.BraidsAndKnots.AssociatorKZ
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `KZComplex`, step 3 of 11: `hasDerivAt_cpowA`

Split from `QOU.Transcendental.BraidsAndKnots.KZComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_cpowA
-/


namespace QOU.KZ.KZComplex

open Set Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]


theorem hasDerivAt_cpowA (A : R) {z : ℂ} (hz : z ∈ Complex.slitPlane) :
    HasDerivAt (cpowA A) (z⁻¹ • (A * cpowA A z)) z :=
  (hasDerivAt_exp_smul_const' (𝕂 := ℂ) A (Complex.log z)).scomp z (Complex.hasDerivAt_log hz)


end QOU.KZ.KZComplex
